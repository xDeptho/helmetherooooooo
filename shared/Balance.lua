-- Script Path: game:GetService("ReplicatedStorage").HHShared.Balance
-- Took 0.06s to decompile.
-- Executor: Potassium (v2.7.6)

-- Decompiled with Potassium's decompiler.

local Formulas = require(script.Parent:WaitForChild("Formulas"));
local NewGear = require(script.Parent:WaitForChild("NewGear"));
local u1 = {
    MONSTERS = {
        { "green bouncer", 1, 20, 2, 10, 6, 8 },
        { "mushroom squish", 3, 45, 4, 20, 13, 16 },
        { "leaflet", 4, 55, 5, 24, 16, 20 },
        { "purple goo", 5, 75, 5, 28, 20, 25 },
        { "yellow hairy monster", 7, 85, 10, 35, 24, 32 },
        { "green walker", 8, 95, 12, 39, 26, 38 },
        { "red bouncer", 10, 110, 16, 46, 31, 50 },
        { "flockling", 12, 130, 24, 51, 35, 60 },
        { "mushroom ball", 15, 150, 28, 62, 40, 80 },
        { "fishurn", 18, 170, 36, 72, 45, 95 },
        { "orange crazy", 20, 185, 42, 79, 49, 105 },
        { "chirplet", 22, 205, 48, 85, 53, 120 },
        { "horned monster", 25, 225, 57, 95, 57, 140 },
        { "crab", 28, 240, 72, 105, 61, 160 },
        { "bouncing mushroom", 30, 255, 72, 112, 64, 170 },
        { "pumpkin creeper", 32, 280, 77, 120, 69, 185 },
        { "penguin", 35, 300, 84, 130, 74, 200 },
        { "kraw", 38, 330, 91, 140, 80, 210 },
        { "yellow puff monster", 42, 390, 100, 150, 87, 225 },
        { "plant monster", 45, 430, 110, 158, 94, 235 },
        { "mushroom bird", 48, 470, 115, 168, 101, 250 },
        { "block bot", 54, 500, 145, 185, 111, 270 },
        { "leafling", 58, 570, 135, 195, 120, 290 },
        { "great frog", 62, 680, 125, 206, 128, 320 },
        { "goo cube", 66, 2000, 115, 220, 200, 600 },
        { "bionic bird", 72, 900, 160, 235, 148, 400 },
        { "night stalker", 78, 950, 175, 255, 161, 440 },
        { "aipster", 84, 1000, 190, 272, 175, 490 },
        { "sasquatch", 90, 1100, 200, 290, 190, 540 },
        { "brick monster", 98, 1150, 255, 312, 210, 570 },
        { "drill bot", 108, 1200, 265, 332, 231, 590 },
        { "glord", 120, 1350, 255, 362, 256, 610 },
        { "lotus eye", 132, 1550, 275, 392, 286, 620 },
        { "dark beholder", 148, 2300, 300, 428, 355, 750 },
        { "kreeton", 165, 3200, 325, 465, 455, 1000 },
        { "repguana", 190, 4800, 365, 522, 620, 1450 },
        { "proteum", 225, 7500, 415, 602, 850, 2050 },
        { "cactusk", 240, 9500, 433, 634, 1003, 2330 },
        { "magmagon", 270, 13800, 470, 698, 1310, 2900 },
        { "scavrat", 300, 18900, 505, 763, 1625, 3450 },
        { "mongrel", 330, 24000, 540, 828, 1940, 4000 },
        { "scorpinch", 360, 30900, 574, 902, 2310, 4600 },
        { "kraken", 400, 40000, 620, 1000, 2800, 5400 },
        { "bullopede", 490, 63000, 725, 1290, 4050, 7000 },
        { "noctopus", 570, 81000, 812, 1490, 5050, 8400 },
        { "omega fluff", 650, 100000, 900, 1700, 6080, 9900 },
        { "gargolem", 760, 131000, 1030, 2000, 7500, 12000 },
        { "lunatick", 900, 177000, 1190, 2380, 9440, 14600 },
        { "titanium vulture", 125, 55000, 340, 465, 10000, 13000 },
        { "Carnelia", 200, 120000, 380, 675, 18000, 15000 },
        { "giant goo cube", 300, 220000, 405, 955, 28500, 30000 },
        { "Wormungus", 375, 290000, 543, 1228, 38250, 45000 },
        { "Kreetus", 450, 360000, 680, 1500, 48000, 60000 },
        { "Eclipsus", 1000, 900000, 1250, 2650, 112500, 140000 }
    },
    NEW_MONSTERS = table.freeze({
        noctopus = true,
        gargolem = true,
        lunatick = true,
        Eclipsus = true,
        cactusk = true,
        scavrat = true,
        scorpinch = true,
        Wormungus = true
    }),
    BOSSES = {
        ["titanium vulture"] = true,
        Carnelia = true,
        ["giant goo cube"] = true,
        Kreetus = true,
        Eclipsus = true,
        Wormungus = true
    },
    TANKS = {
        ["goo cube"] = true
    },
    BOSS_RESPAWN = 300,
    BOSS_SECONDS = 40,
    BOSS_SECONDS_ALONE = 25
};
u1.BOSS_TOLD = ("However strong you are, a boss lasts %d seconds, so everybody gets a share. When you are alone with it: %d seconds."):format(u1.BOSS_SECONDS, u1.BOSS_SECONDS_ALONE);

function u1.bossPart(p2: table, p3: number) -- Line: 110
    table.sort(p2);

    for i, v in p2 do
        local v4 = p3 / (#p2 - i + 1);

        if v4 < v then
            return v4;
        end;

        p3 = p3 - v;
    end;

    return (1 / 0);
end;

u1.RESPAWN_PART = 1.5;
u1.RESPAWN_MIN = 3;
u1.monster = {};

for i, v in u1.MONSTERS do
    u1.monster[v[1]] = {
        order = i,
        level = v[2],
        health = v[3],
        defense = v[4],
        power = v[5],
        xp = v[6],
        worth = v[7]
    };
end;

u1.TOUGHER = table.freeze({
    cactusk = 1.07,
    magmagon = 1.2,
    scavrat = 1.33,
    scorpinch = 1.55,
    mongrel = 1.45,
    kraken = 1.7,
    bullopede = 2,
    noctopus = 2.1,
    ["omega fluff"] = 2.17,
    gargolem = 2.28,
    lunatick = 2.4
});
u1.SIZE = {
    ["green bouncer"] = 1.2,
    ["mushroom squish"] = 1.1,
    ["purple goo"] = 1.3,
    ["yellow hairy monster"] = 1.1,
    ["red bouncer"] = 1.2,
    flockling = 0.85,
    ["mushroom ball"] = 1.15,
    ["orange crazy"] = 1.15,
    chirplet = 0.95,
    crab = 1.1,
    ["pumpkin creeper"] = 1.15,
    penguin = 1.15,
    kraw = 0.9,
    ["mushroom bird"] = 0.85,
    ["block bot"] = 1.1,
    leafling = 1.1,
    ["great frog"] = 1.05,
    ["goo cube"] = 0.75,
    ["bionic bird"] = 1.15,
    ["night stalker"] = 1.1,
    aipster = 1.15,
    sasquatch = 1.05,
    ["brick monster"] = 1.05,
    glord = 0.95,
    ["lotus eye"] = 0.9,
    ["dark beholder"] = 0.85,
    repguana = 0.85,
    proteum = 0.8,
    magmagon = 0.8,
    mongrel = 0.9,
    kraken = 0.95,
    bullopede = 1,
    ["omega fluff"] = 1,
    Carnelia = 1,
    ["giant goo cube"] = 1.4,
    Kreetus = 1.05,
    noctopus = 1,
    gargolem = 1,
    lunatick = 1,
    Eclipsus = 1,
    cactusk = 0.85,
    scavrat = 0.88,
    scorpinch = 0.9,
    Wormungus = 0.92
};

local function ownLevel(p5: number, p6: number) -- Line: 151
    -- upvalues: u1 (copy)
    local v7 = nil;

    for _, v in u1.MONSTERS do
        if not (u1.BOSSES[v[1]] or u1.TANKS[v[1]]) then
            if p5 <= v[2] then
                if v7 then
                    return v7[p6] + (v[p6] - v7[p6]) * (p5 - v7[2]) / (v[2] - v7[2]);
                end;

                return v[p6];
            end;

            v7 = v;
        end;
    end;

    return v7[p6];
end;

function u1.coinsAt(p8: number) -- Line: 163
    -- upvalues: ownLevel (copy)
    return ownLevel(p8, 7);
end;

function u1.xpAt(p9: number) -- Line: 166
    -- upvalues: ownLevel (copy)
    return ownLevel(p9, 6);
end;

u1.TRAVEL_FREE_UNTIL = 10;
u1.TRAVEL_KILLS = 2;

function u1.travelFare(p10: number) -- Line: 173
    -- upvalues: u1 (copy)
    if p10 <= u1.TRAVEL_FREE_UNTIL then
        return 0;
    end;

    local v11 = u1.coinsAt(p10) * u1.TRAVEL_KILLS / 10 + 0.5;

    return math.floor(v11) * 10;
end;

u1.BOX_LOW = 0.15;
u1.BOX_HIGH = 0.35;
u1.BOX_LEAST = 32;

function u1.boxWorth(p12: table?) -- Line: 184
    -- upvalues: u1 (copy)
    local v13 = 0;
    local v14 = 0;

    for _, v in p12 or {} do
        local v15 = u1.monster[v];

        if v15 and not u1.BOSSES[v] then
            local v16;

            if u1.TANKS[v] then
                v16 = u1.coinsAt(v15.level);
            else
                v16 = v15.worth / u1.killWeight(v15.level);
            end;

            v13 = v13 + v16;
            v14 = v14 + 1;
        end;
    end;

    return math.max(u1.BOX_LEAST, v14 <= 0 and 0 or v13 / v14);
end;

function u1.boxCoins(p17: table?, p18: number) -- Line: 196
    -- upvalues: u1 (copy)
    local v19 = u1.boxWorth(p17) * (u1.BOX_LOW + (u1.BOX_HIGH - u1.BOX_LOW) * p18) + 0.5;

    return math.floor(v19);
end;

u1.SPEED = {
    crab = 1.1,
    mongrel = 1.15,
    bullopede = 1.2,
    ["omega fluff"] = 1.2,
    proteum = 1.05,
    noctopus = 1.1,
    gargolem = 1.05,
    lunatick = 1.2,
    cactusk = 0.8,
    scavrat = 1.2,
    scorpinch = 1
};
u1.MERCY_TICKS = 18;
u1.ARRIVE_TICKS = 20;
u1.ATTACK_TICKS = 32;
u1.ATTACK_QUICK = 26;
u1.ATTACK_HEAVY = 44;
u1.ATTACK_BOSS = 40;
u1.QUICK = { "green bouncer", "purple goo", "red bouncer", "bouncing mushroom", "crab", "flockling", "chirplet", "kraw", "mushroom bird", "bionic bird" };
u1.HEAVY = { "goo cube", "brick monster", "drill bot", "glord", "lotus eye", "dark beholder", "kreeton", "repguana", "proteum", "magmagon", "mongrel", "kraken", "bullopede", "omega fluff", "noctopus", "gargolem", "lunatick", "cactusk", "scorpinch" };

function u1.attackTicks(p20: string) -- Line: 212
    -- upvalues: u1 (copy)
    if u1.BOSSES[p20] then
        return u1.ATTACK_BOSS;
    end;

    if table.find(u1.QUICK, p20) then
        return u1.ATTACK_QUICK;
    end;

    if table.find(u1.HEAVY, p20) then
        return u1.ATTACK_HEAVY;
    end;

    return u1.ATTACK_TICKS;
end;

u1.BURN = table.freeze({
    every = 20,
    bites = 3,
    most = 0.15
});
u1.NO_ELEMENT = table.freeze({
    Carnelia = true,
    Kreetus = true,
    Eclipsus = true,
    Wormungus = true
});

function u1.burnBite(p21: number, p22: number, p23: number, p24: number) -- Line: 230
    -- upvalues: u1 (copy)
    if p21 <= 0 or p22 <= 0 then
        return 0;
    end;

    local most = u1.BURN.most;
    local v25 = p22 * 2 / math.max(1, p23 + p24);
    local v26 = p21 * math.min(most, v25) + 0.5;
    local math_floor_ret = math.floor(v26);

    return math.max(1, math_floor_ret);
end;

u1.SPARK = table.freeze({
    reach = 280,
    after = 0.1,
    most = 0.2
});

function u1.sparkJump(p27: number, p28: number, p29: number, p30: number) -- Line: 241
    -- upvalues: u1 (copy)
    if p27 <= 0 or p28 <= 0 then
        return 0;
    end;

    local most = u1.SPARK.most;
    local v31 = p28 * 3 / math.max(1, p29 + p30);
    local v32 = p27 * math.min(most, v31) + 0.5;
    local math_floor_ret = math.floor(v32);

    return math.max(1, math_floor_ret);
end;

u1.BARE_DEFENSE = 0.25;

function u1.defensive(p33: number, p34: number) -- Line: 252
    -- upvalues: u1 (copy)
    local math_floor_ret = math.floor(p33);
    local math_max_ret = math.max(0, math_floor_ret);
    local v35 = math_max_ret * math.max(0, p34);
    local math_sqrt_ret = math.sqrt(v35);

    return math.max(math_sqrt_ret, math_max_ret * u1.BARE_DEFENSE);
end;

u1.ARMOR_MOST = 0.9;
u1.ARMOR_WHOLE = 2;

function u1.hurt(p36: number, p37: number, p38: number, p39: number) -- Line: 264
    -- upvalues: u1 (copy)
    local math_max_ret = math.max(0, p36);
    local v40 = u1.defensive(p37, p38);

    if math_max_ret <= 0 then
        return 0;
    end;

    local math_clamp_ret = math.clamp((v40 / math_max_ret - 1) / (u1.ARMOR_WHOLE - 1), 0, 1);
    local v41 = math.max(math_max_ret - v40, math_max_ret * (1 - u1.ARMOR_MOST) * (1 - math_clamp_ret)) * (1 - math.clamp(p39, 0, 1)) + 1e-6;

    return math.floor(v41);
end;

u1.CLEAVE = 3;
u1.WARRIOR_GUARD = 0.35;
u1.FELT = 0.03;
u1.FELT_BOSS = 0.002;
u1.FELT_SWING = 12;

function u1.felt(p42: string, p43: number, p44: number?, p45: number?) -- Line: 294
    -- upvalues: u1 (copy)
    local v46 = u1.monster[p42];

    if not v46 then
        return true;
    end;

    local v47 = p43 / math.clamp(p45 or 1, 0.05, 1);

    if p44 and p44 > 0 then
        v47 = v47 * math.max(1, u1.FELT_SWING / p44);
    end;

    local v48;

    if u1.BOSSES[p42] then
        v48 = u1.FELT_BOSS;
    elseif u1.TANKS[p42] then
        v48 = u1.FELT / 2;
    else
        v48 = u1.FELT;
    end;

    return v46.health / (u1.TOUGHER[p42] or 1) * v48 <= v47;
end;

function u1.touched(p49: string?, p50: number) -- Line: 305
    -- upvalues: u1 (copy)
    if p49 == "warrior" then
        return math.floor(p50 * (1 - u1.WARRIOR_GUARD));
    end;

    return p50;
end;

function u1.enemies(p51) -- Line: 310
    -- upvalues: u1 (copy)
    local v52 = {};

    for i, v in p51 do
        local table_clone_ret = table.clone(v);
        local v53 = u1.monster[i];

        if v53 then
            local health = v53.health;
            local defense = v53.defense;
            local power = v53.power;
            local xp = v53.xp;
            local worth = v53.worth;
            table_clone_ret.level = v53.level;
            table_clone_ret.health = health;
            table_clone_ret.defense = defense;
            table_clone_ret.power = power;
            table_clone_ret.xp = xp;
            table_clone_ret.worth = worth;
            table_clone_ret.boss = u1.BOSSES[i];
            table_clone_ret.speed = u1.SPEED[i] or table_clone_ret.speed;
        end;

        v52[i] = table_clone_ret;
    end;

    return v52;
end;

function u1.respawnSeconds(p54: number, p55: number, p56: boolean) -- Line: 326
    -- upvalues: u1 (copy)
    if p56 then
        return u1.BOSS_RESPAWN;
    end;

    local v57 = p54 * u1.RESPAWN_PART;
    local math_min_ret = math.min(v57, u1.RESPAWN_MIN);
    local v58 = v57 / (math.max(0, p55 - 1) * 0.25 + 1) + 0.5;
    local math_floor_ret = math.floor(v58);

    return math.max(math_min_ret, math_floor_ret);
end;

u1.PACK_SMALL = 3;
u1.PACK_WIDE = 2;
u1.PACK_MOST = 3;
u1.PACK_NARROW = 100;
u1.PACK_LEVEL = 8;
u1.AREA_PACKS = 30;
u1.AREA_MOST = 40;

function u1.packSize(p59: string, p60: number) -- Line: 340
    -- upvalues: u1 (copy)
    local v61 = u1.monster[p59];

    if not v61 or (u1.BOSSES[p59] or table.find(u1.GIANTS, p59)) then
        return 1;
    end;

    if u1.PACK_NARROW < p60 or (u1.TANKS[p59] or v61.level < u1.PACK_LEVEL) then
        return u1.PACK_WIDE;
    end;

    return u1.PACK_SMALL;
end;

u1.PACK_BACK = table.freeze({ 15, 25, 40 });
u1.PACK_HERO = 0.25;
u1.PACK_SOONEST = 0.2;
u1.PACK_FIRST_MIN = 2;
u1.PACK_GAP_MIN = 1;

local function packPart(p62: number) -- Line: 358
    -- upvalues: u1 (copy)
    local PACK_SOONEST = u1.PACK_SOONEST;
    local v63 = 1 / (1 + u1.PACK_HERO * math.max(0, p62 - 1));

    return math.max(PACK_SOONEST, v63);
end;

function u1.packFirst(p64: number, p65: number) -- Line: 362
    -- upvalues: u1 (copy)
    local v66 = u1.PACK_BACK[1] * p65 / 10;
    local math_min_ret = math.min(v66, u1.PACK_FIRST_MIN);
    local PACK_SOONEST = u1.PACK_SOONEST;
    local v67 = 1 / (1 + u1.PACK_HERO * math.max(0, p64 - 1));
    local v68 = v66 * math.max(PACK_SOONEST, v67);

    return math.max(math_min_ret, v68);
end;

function u1.packGap(p69: number, p70: number, p71: number) -- Line: 367
    -- upvalues: u1 (copy)
    local math_clamp_ret = math.clamp(p69, 2, #u1.PACK_BACK);
    local v72 = (u1.PACK_BACK[math_clamp_ret] - u1.PACK_BACK[math_clamp_ret - 1]) * p71 / 10;
    local math_min_ret = math.min(v72, u1.PACK_GAP_MIN);
    local PACK_SOONEST = u1.PACK_SOONEST;
    local v73 = 1 / (1 + u1.PACK_HERO * math.max(0, p70 - 1));
    local v74 = v72 * math.max(PACK_SOONEST, v73);

    return math.max(math_min_ret, v74);
end;

u1.CROWD_OVER = 3;
u1.CROWD_EACH = 2;

function u1.crowdMonsters(p75: number, p76: number) -- Line: 376
    -- upvalues: u1 (copy)
    return math.clamp((p75 - u1.CROWD_OVER) * u1.CROWD_EACH, 0, p76);
end;

u1.FIRST_ARRIVAL = 1;
local table_freeze_ret = table.freeze({ 0, 2, 5 });
u1.FILL_PART = 0.6;
u1.FILL_GAPS = table_freeze_ret;

function u1.fillSeconds(p77: number) -- Line: 385
    -- upvalues: u1 (copy)
    return p77 * u1.FILL_PART;
end;

function u1.fillGap(p78: number, p79: number) -- Line: 388
    -- upvalues: u1 (copy)
    return u1.FILL_GAPS[math.clamp(p78, 1, #u1.FILL_GAPS)] * p79 / 10;
end;

function u1.arrivalSeconds(p80: number, p81: number, p82: number) -- Line: 391
    -- upvalues: u1 (copy)
    return u1.FIRST_ARRIVAL + p82 * (p80 - 1) / math.max(1, p81 - 1);
end;

u1.AREA_MONSTERS = {
    [30] = {},
    [55] = {},
    [6] = { "green bouncer", "purple goo", "green walker" },
    [7] = { "green bouncer", "purple goo" },
    [8] = { "purple goo", "green walker" },
    [9] = { "yellow hairy monster" },
    [13] = { "yellow hairy monster", "yellow hairy monster", "yellow puff monster" },
    [34] = { "night stalker" },
    [40] = { "night stalker", "dark beholder" },
    [42] = { "repguana" },
    [43] = { "repguana" },
    [44] = { "mushroom squish", "flockling" },
    [45] = { "mushroom squish" },
    [48] = { "mushroom squish", "flockling" },
    [52] = { "mushroom ball" },
    [54] = { "mushroom ball", "bouncing mushroom" },
    [57] = { "bouncing mushroom", "mushroom bird" },
    [59] = { "red bouncer", "crab" },
    [63] = { "horned monster" },
    [115] = { "horned monster" },
    [65] = { "pumpkin creeper" },
    [66] = { "pumpkin creeper" },
    [68] = { "plant monster" },
    [69] = { "plant monster" },
    [70] = { "plant monster", "lotus eye" },
    [72] = { "plant monster", "Carnelia" },
    [73] = { "lotus eye" },
    [75] = { "kraw", "great frog" },
    [77] = { "great frog" },
    [80] = { "great frog" },
    [82] = { "penguin" },
    [86] = { "proteum" },
    [87] = { "proteum" },
    [89] = { "fishurn" },
    [90] = { "fishurn" },
    [91] = { "fishurn" },
    [95] = { "leaflet" },
    [96] = { "leaflet" },
    [99] = { "glord" },
    [100] = { "glord" },
    [101] = { "leaflet" },
    [102] = { "leaflet" },
    [103] = { "leaflet", "leafling" },
    [106] = { "mongrel", "magmagon" },
    [110] = { "bouncing mushroom", "mushroom bird" },
    [116] = { "night stalker", "Kreetus" },
    [127] = { "mushroom ball" },
    [144] = { "omega fluff" }
};
u1.BOSS_PLACES = table.freeze({
    Carnelia = { 3090, 1180 },
    Kreetus = { 866, 1840 },
    Eclipsus = { 4125, 2170 },
    Wormungus = { 4100, 2170 }
});
u1.HIGH_PLACES = {
    [37] = { {
            x = 3547,
            floor = 687,
            kind = "kreeton"
        }, {
            x = 4207,
            floor = 687,
            kind = "dark beholder"
        } },
    [100] = { {
            x = 4290,
            floor = 355
        } }
};
u1.GROUPS = {
    [35] = { {
            kind = "dark beholder",
            x = 907,
            floor = 1840,
            n = 1
        }, {
            kind = "dark beholder",
            x = 1237,
            floor = 1717,
            n = 1
        }, {
            kind = "dark beholder",
            x = 1567,
            floor = 1552,
            n = 1
        }, {
            kind = "dark beholder",
            x = 2062,
            floor = 1345,
            n = 2
        }, {
            kind = "dark beholder",
            x = 2392,
            floor = 1345,
            n = 2
        }, {
            kind = "dark beholder",
            x = 2800,
            floor = 1015,
            n = 3
        }, {
            kind = "dark beholder",
            x = 3060,
            floor = 1015,
            n = 2
        }, {
            kind = "dark beholder",
            x = 3500,
            floor = 685,
            n = 3
        }, {
            kind = "dark beholder",
            x = 3890,
            floor = 685,
            n = 3
        }, {
            kind = "dark beholder",
            x = 4680,
            floor = 1015,
            n = 3
        }, {
            kind = "dark beholder",
            x = 4940,
            floor = 1015,
            n = 2
        } },
    [41] = { {
            kind = "repguana",
            x = 3380,
            floor = 1180,
            n = 3
        }, {
            kind = "repguana",
            x = 3960,
            floor = 1180,
            n = 3
        }, {
            kind = "repguana",
            x = 2800,
            floor = 1180,
            n = 3
        } },
    [42] = { {
            kind = "repguana",
            x = 3390,
            floor = 1675,
            n = 3
        }, {
            kind = "repguana",
            x = 2900,
            floor = 1675,
            n = 2
        }, {
            kind = "repguana",
            x = 4250,
            floor = 850,
            n = 2
        }, {
            kind = "repguana",
            x = 4950,
            floor = 850,
            n = 2
        }, {
            kind = "repguana",
            x = 1100,
            floor = 1345,
            n = 2
        }, {
            kind = "repguana",
            x = 1750,
            floor = 1345,
            n = 2
        } },
    [86] = { {
            kind = "proteum",
            x = 5150,
            floor = 1675,
            n = 3
        }, {
            kind = "proteum",
            x = 4300,
            floor = 1345,
            n = 2
        }, {
            kind = "proteum",
            x = 3500,
            floor = 1345,
            n = 2
        }, {
            kind = "proteum",
            x = 1900,
            floor = 1675,
            n = 3
        }, {
            kind = "proteum",
            x = 900,
            floor = 1675,
            n = 3
        } },
    [87] = { {
            kind = "proteum",
            x = 1250,
            floor = 1840,
            n = 2
        }, {
            kind = "proteum",
            x = 1990,
            floor = 1840,
            n = 3
        }, {
            kind = "proteum",
            x = 2730,
            floor = 1840,
            n = 2
        }, {
            kind = "proteum",
            x = 3440,
            floor = 1840,
            n = 2
        }, {
            kind = "proteum",
            x = 4150,
            floor = 1840,
            n = 2
        }, {
            kind = "proteum",
            x = 4950,
            floor = 1840,
            n = 3
        } },
    [104] = { {
            kind = "magmagon",
            x = 1900,
            floor = 850,
            n = 3
        }, {
            kind = "magmagon",
            x = 3170,
            floor = 1180,
            n = 2
        }, {
            kind = "magmagon",
            x = 3600,
            floor = 1180,
            n = 2
        }, {
            kind = "magmagon",
            x = 4030,
            floor = 1180,
            n = 2
        }, {
            kind = "magmagon",
            x = 4460,
            floor = 1180,
            n = 2
        }, {
            kind = "magmagon",
            x = 4890,
            floor = 1180,
            n = 2
        } },
    [105] = { {
            kind = "magmagon",
            x = 1070,
            floor = 1840,
            n = 3
        }, {
            kind = "magmagon",
            x = 1640,
            floor = 1840,
            n = 2
        }, {
            kind = "magmagon",
            x = 2400,
            floor = 1840,
            n = 3
        }, {
            kind = "magmagon",
            x = 3877,
            floor = 850,
            n = 3
        } },
    [106] = { {
            kind = "magmagon",
            x = 900,
            floor = 850,
            n = 1
        }, {
            kind = "mongrel",
            x = 1580,
            floor = 850,
            n = 3
        }, {
            kind = "magmagon",
            x = 2260,
            floor = 850,
            n = 1
        }, {
            kind = "magmagon",
            x = 3210,
            floor = 1345,
            n = 1
        }, {
            kind = "magmagon",
            x = 3575,
            floor = 1345,
            n = 1
        }, {
            kind = "mongrel",
            x = 3940,
            floor = 1345,
            n = 1
        }, {
            kind = "magmagon",
            x = 4305,
            floor = 1345,
            n = 1
        }, {
            kind = "mongrel",
            x = 4670,
            floor = 1345,
            n = 1
        }, {
            kind = "mongrel",
            x = 5035,
            floor = 1345,
            n = 1
        } },
    [107] = { {
            kind = "mongrel",
            x = 1120,
            floor = 1840,
            n = 2
        }, {
            kind = "mongrel",
            x = 1740,
            floor = 1840,
            n = 2
        }, {
            kind = "mongrel",
            x = 2360,
            floor = 1840,
            n = 2
        }, {
            kind = "mongrel",
            x = 3640,
            floor = 850,
            n = 2
        }, {
            kind = "mongrel",
            x = 4300,
            floor = 850,
            n = 2
        }, {
            kind = "mongrel",
            x = 2080,
            floor = 190,
            n = 2
        }, {
            kind = "mongrel",
            x = 2560,
            floor = 190,
            n = 2
        } },
    [108] = { {
            kind = "mongrel",
            x = 1237,
            floor = 1510,
            n = 1
        }, {
            kind = "mongrel",
            x = 1732,
            floor = 1510,
            n = 1
        }, {
            kind = "mongrel",
            x = 2227,
            floor = 1510,
            n = 1
        }, {
            kind = "mongrel",
            x = 2722,
            floor = 1510,
            n = 1
        }, {
            kind = "mongrel",
            x = 3217,
            floor = 1510,
            n = 1
        }, {
            kind = "mongrel",
            x = 3712,
            floor = 1510,
            n = 1
        }, {
            kind = "mongrel",
            x = 4207,
            floor = 1510,
            n = 1
        }, {
            kind = "mongrel",
            x = 5250,
            floor = 1180,
            n = 3
        }, {
            kind = "mongrel",
            x = 1640,
            floor = 520,
            n = 2
        }, {
            kind = "mongrel",
            x = 2500,
            floor = 520,
            n = 2
        }, {
            kind = "mongrel",
            x = 3360,
            floor = 520,
            n = 2
        } },
    [134] = { {
            kind = "kraken",
            x = 1000,
            floor = 1180,
            n = 1
        }, {
            kind = "kraken",
            x = 1600,
            floor = 1180,
            n = 2
        }, {
            kind = "kraken",
            x = 2200,
            floor = 1180,
            n = 2
        }, {
            kind = "kraken",
            x = 3060,
            floor = 1345,
            n = 2
        }, {
            kind = "kraken",
            x = 3480,
            floor = 1345,
            n = 2
        }, {
            kind = "kraken",
            x = 3900,
            floor = 1345,
            n = 1
        }, {
            kind = "kraken",
            x = 4320,
            floor = 1345,
            n = 1
        }, {
            kind = "kraken",
            x = 5197,
            floor = 1675,
            n = 1
        } },
    [135] = { {
            kind = "kraken",
            x = 1100,
            floor = 1840,
            n = 3
        }, {
            kind = "kraken",
            x = 1560,
            floor = 1840,
            n = 2
        }, {
            kind = "kraken",
            x = 2720,
            floor = 1345,
            n = 2
        }, {
            kind = "kraken",
            x = 3290,
            floor = 1345,
            n = 2
        }, {
            kind = "kraken",
            x = 3860,
            floor = 1345,
            n = 2
        } },
    [136] = { {
            kind = "bullopede",
            x = 1240,
            floor = 685,
            n = 3
        }, {
            kind = "bullopede",
            x = 2710,
            floor = 1180,
            n = 3
        }, {
            kind = "bullopede",
            x = 3240,
            floor = 1180,
            n = 2
        }, {
            kind = "bullopede",
            x = 4500,
            floor = 1675,
            n = 2
        }, {
            kind = "bullopede",
            x = 4880,
            floor = 1675,
            n = 2
        } },
    [137] = { {
            kind = "bullopede",
            x = 1300,
            floor = 1675,
            n = 3
        }, {
            kind = "bullopede",
            x = 2000,
            floor = 1675,
            n = 3
        }, {
            kind = "bullopede",
            x = 4430,
            floor = 1345,
            n = 3
        }, {
            kind = "bullopede",
            x = 4960,
            floor = 1345,
            n = 2
        } },
    [142] = { {
            kind = "omega fluff",
            x = 2990,
            floor = 1675,
            n = 2
        }, {
            kind = "omega fluff",
            x = 3580,
            floor = 1675,
            n = 1
        }, {
            kind = "omega fluff",
            x = 4170,
            floor = 1675,
            n = 2
        }, {
            kind = "omega fluff",
            x = 4790,
            floor = 685,
            n = 2
        }, {
            kind = "omega fluff",
            x = 5180,
            floor = 685,
            n = 2
        }, {
            kind = "omega fluff",
            x = 907,
            floor = 1180,
            n = 1
        }, {
            kind = "omega fluff",
            x = 1350,
            floor = 1180,
            n = 1
        }, {
            kind = "omega fluff",
            x = 1790,
            floor = 1180,
            n = 1
        }, {
            kind = "omega fluff",
            x = 2230,
            floor = 1180,
            n = 1
        }, {
            kind = "omega fluff",
            x = 2200,
            floor = 190,
            n = 2
        }, {
            kind = "omega fluff",
            x = 2790,
            floor = 190,
            n = 1
        }, {
            kind = "omega fluff",
            x = 3190,
            floor = 190,
            n = 2
        } },
    [143] = { {
            kind = "omega fluff",
            x = 950,
            floor = 1840,
            n = 2
        }, {
            kind = "omega fluff",
            x = 1450,
            floor = 1840,
            n = 1
        }, {
            kind = "omega fluff",
            x = 1760,
            floor = 1840,
            n = 2
        }, {
            kind = "omega fluff",
            x = 2840,
            floor = 1840,
            n = 2
        }, {
            kind = "omega fluff",
            x = 3270,
            floor = 1840,
            n = 2
        }, {
            kind = "omega fluff",
            x = 3700,
            floor = 1840,
            n = 2
        }, {
            kind = "omega fluff",
            x = 4130,
            floor = 1840,
            n = 2
        } },
    [144] = { {
            kind = "omega fluff",
            x = 1400,
            floor = 1675,
            n = 2
        }, {
            kind = "omega fluff",
            x = 1850,
            floor = 1675,
            n = 2
        }, {
            kind = "omega fluff",
            x = 3650,
            floor = 1675,
            n = 2
        }, {
            kind = "omega fluff",
            x = 4180,
            floor = 1675,
            n = 2
        }, {
            kind = "omega fluff",
            x = 4640,
            floor = 1675,
            n = 2
        }, {
            kind = "omega fluff",
            x = 5150,
            floor = 1675,
            n = 2
        } },
    [147] = { {
            kind = "noctopus",
            x = 1072,
            floor = 1510,
            n = 1
        }, {
            kind = "noctopus",
            x = 2475,
            floor = 1345,
            n = 3
        }, {
            kind = "noctopus",
            x = 3380,
            floor = 1840,
            n = 3
        }, {
            kind = "noctopus",
            x = 4700,
            floor = 1840,
            n = 1
        }, {
            kind = "noctopus",
            x = 5360,
            floor = 1345,
            n = 2
        }, {
            kind = "noctopus",
            x = 3400,
            floor = 850,
            n = 2
        }, {
            kind = "noctopus",
            x = 4000,
            floor = 850,
            n = 2
        } },
    [149] = { {
            kind = "noctopus",
            x = 907,
            floor = 1510,
            n = 1
        }, {
            kind = "noctopus",
            x = 1730,
            floor = 1180,
            n = 2
        }, {
            kind = "noctopus",
            x = 2390,
            floor = 1675,
            n = 1
        }, {
            kind = "noctopus",
            x = 3880,
            floor = 1675,
            n = 1
        }, {
            kind = "noctopus",
            x = 4540,
            floor = 1345,
            n = 2
        }, {
            kind = "noctopus",
            x = 2800,
            floor = 685,
            n = 3
        }, {
            kind = "noctopus",
            x = 3450,
            floor = 685,
            n = 2
        } },
    [150] = { {
            kind = "gargolem",
            x = 1072,
            floor = 2170,
            n = 1
        }, {
            kind = "gargolem",
            x = 1730,
            floor = 1840,
            n = 2
        }, {
            kind = "gargolem",
            x = 2560,
            floor = 1510,
            n = 2
        }, {
            kind = "gargolem",
            x = 3547,
            floor = 2170,
            n = 2
        }, {
            kind = "gargolem",
            x = 4455,
            floor = 1675,
            n = 1
        }, {
            kind = "gargolem",
            x = 5300,
            floor = 2005,
            n = 2
        }, {
            kind = "gargolem",
            x = 5530,
            floor = 1180,
            n = 2
        }, {
            kind = "gargolem",
            x = 3800,
            floor = 685,
            n = 1
        } },
    [151] = { {
            kind = "lunatick",
            x = 600,
            floor = 2005,
            n = 1
        }, {
            kind = "lunatick",
            x = 2230,
            floor = 1675,
            n = 2
        }, {
            kind = "lunatick",
            x = 2890,
            floor = 2170,
            n = 1
        }, {
            kind = "lunatick",
            x = 4200,
            floor = 2170,
            n = 1
        }, {
            kind = "lunatick",
            x = 4870,
            floor = 1675,
            n = 2
        }, {
            kind = "lunatick",
            x = 6350,
            floor = 2005,
            n = 1
        }, {
            kind = "lunatick",
            x = 1155,
            floor = 1180,
            n = 2
        }, {
            kind = "lunatick",
            x = 5860,
            floor = 1180,
            n = 2
        }, {
            kind = "lunatick",
            x = 3550,
            floor = 685,
            n = 2
        } },
    [153] = { {
            kind = "cactusk",
            x = 1000,
            floor = 1675,
            n = 1
        }, {
            kind = "cactusk",
            x = 1815,
            floor = 1180,
            n = 2
        }, {
            kind = "cactusk",
            x = 2805,
            floor = 1675,
            n = 2
        }, {
            kind = "cactusk",
            x = 3960,
            floor = 1840,
            n = 2
        }, {
            kind = "cactusk",
            x = 4785,
            floor = 1675,
            n = 1
        }, {
            kind = "cactusk",
            x = 5445,
            floor = 1345,
            n = 2
        }, {
            kind = "cactusk",
            x = 3000,
            floor = 1015,
            n = 2
        }, {
            kind = "cactusk",
            x = 3640,
            floor = 1015,
            n = 1
        } },
    [155] = { {
            kind = "cactusk",
            x = 2145,
            floor = 1675,
            n = 2
        }, {
            kind = "cactusk",
            x = 4870,
            floor = 1345,
            n = 2
        }, {
            kind = "cactusk",
            x = 5700,
            floor = 1675,
            n = 2
        }, {
            kind = "scavrat",
            x = 3150,
            floor = 1180,
            n = 2
        }, {
            kind = "scavrat",
            x = 3960,
            floor = 1840,
            n = 3
        }, {
            kind = "scavrat",
            x = 3960,
            floor = 685,
            n = 1
        } },
    [156] = { {
            kind = "scavrat",
            x = 1072,
            floor = 2170,
            n = 1
        }, {
            kind = "scavrat",
            x = 1815,
            floor = 1675,
            n = 3
        }, {
            kind = "scavrat",
            x = 2700,
            floor = 2170,
            n = 2
        }, {
            kind = "scavrat",
            x = 3400,
            floor = 2170,
            n = 2
        }, {
            kind = "scavrat",
            x = 4290,
            floor = 1840,
            n = 2
        }, {
            kind = "scavrat",
            x = 5300,
            floor = 2170,
            n = 2
        }, {
            kind = "scavrat",
            x = 5530,
            floor = 1345,
            n = 2
        } },
    [157] = { {
            kind = "scorpinch",
            x = 1000,
            floor = 2005,
            n = 1
        }, {
            kind = "scorpinch",
            x = 2310,
            floor = 1345,
            n = 3
        }, {
            kind = "scorpinch",
            x = 3200,
            floor = 2005,
            n = 2
        }, {
            kind = "scorpinch",
            x = 3900,
            floor = 2005,
            n = 2
        }, {
            kind = "scorpinch",
            x = 4700,
            floor = 1510,
            n = 2
        }, {
            kind = "scorpinch",
            x = 5400,
            floor = 2005,
            n = 1
        }, {
            kind = "scorpinch",
            x = 5690,
            floor = 1180,
            n = 2
        }, {
            kind = "scorpinch",
            x = 3217,
            floor = 685,
            n = 1
        } },
    [158] = { {
            kind = "scorpinch",
            x = 1980,
            floor = 2170,
            n = 2
        }, {
            kind = "scorpinch",
            x = 2722,
            floor = 2170,
            n = 2
        }, {
            kind = "scorpinch",
            x = 2557,
            floor = 1345,
            n = 2
        } }
};
u1.EMPTY = table.freeze({
    [105] = { 190, 1510 }
});
u1.AREA_PACK = table.freeze({
    [43] = 2
});
u1.HOMES = {
    [13] = {
        ["yellow puff monster"] = { 2200, (1 / 0) }
    },
    [29] = {
        ["block bot"] = { 0, 4950 }
    },
    [116] = {
        ["night stalker"] = { 1350, (1 / 0) }
    }
};
u1.CLOSED_PORTALS = {
    [12] = {
        [7] = true
    },
    [30] = {
        [6] = true
    },
    [86] = {
        [3] = true
    },
    [87] = {
        [3] = true,
        [4] = true
    },
    [88] = {
        [4] = true
    }
};

function u1.portalOpen(p83: number, p84: number) -- Line: 669
    -- upvalues: u1 (copy)
    local v85 = u1.CLOSED_PORTALS[p83];

    if v85 then
        v85 = v85[p84];
    end;

    return not v85;
end;

u1.GIANTS = { "magmagon", "repguana", "proteum", "mongrel", "kraken", "bullopede", "omega fluff", "noctopus", "gargolem", "lunatick", "cactusk", "scavrat", "scorpinch" };
u1.MAX_MONSTERS = 13;
u1.MAX_GIANTS = 8;
u1.PLACES = table.freeze({
    [28] = 12,
    [29] = 12,
    [35] = 23,
    [37] = 12,
    [41] = 9,
    [42] = 13,
    [86] = 13,
    [87] = 14,
    [100] = 13,
    [104] = 13,
    [105] = 11,
    [106] = 11,
    [107] = 14,
    [108] = 16,
    [134] = 12,
    [135] = 11,
    [136] = 12,
    [137] = 11,
    [142] = 18,
    [143] = 13,
    [144] = 12,
    [147] = 14,
    [149] = 12,
    [150] = 13,
    [151] = 14,
    [153] = 13,
    [155] = 12,
    [156] = 14,
    [157] = 14,
    [158] = 6
});

function u1.spawnCount(p86: table, p87: number) -- Line: 683
    -- upvalues: u1 (copy)
    local MAX_MONSTERS = u1.MAX_MONSTERS;

    for _, v in p86 do
        if table.find(u1.GIANTS, v) then
            MAX_MONSTERS = u1.MAX_GIANTS;
        end;
    end;

    local math_floor_ret = math.floor(p87 * 0.42 + 0.5);
    local math_min_ret = math.min(6, MAX_MONSTERS);

    return math.clamp(math_floor_ret, math_min_ret, MAX_MONSTERS);
end;

u1.STEP_ASIDE = {
    [4] = {
        Alfred = 60
    },
    [6] = {
        Chad = 50
    },
    [7] = {
        ["Sales Man"] = 28
    },
    [15] = {
        ["Ron Anderson"] = -36
    },
    [16] = {
        Susan = -40,
        Snoop = 90
    },
    [17] = {
        Wayne = 34
    },
    [20] = {
        Rita = -19
    },
    [58] = {
        ["Vlad Shoe"] = 94
    },
    [78] = {
        Scott = 24
    },
    [79] = {
        Tanya = 48,
        Chance = 50
    },
    [92] = {
        Betty = 50
    },
    [117] = {
        Rebecca = -76,
        Viper = -42
    },
    [120] = {
        Carter = -52
    },
    [122] = {
        Charles = 30
    },
    [123] = {
        Lewis = -56
    },
    [140] = {
        Tanya = 32
    }
};
u1.ARRIVE = {
    [58] = { 413, 620 },
    [33] = { 3800, 800 },
    [41] = { 413, 1175 },
    [12] = { 1060, 1505 },
    [30] = { 5940, 1250 }
};
u1.REACHED = {
    [58] = { 3400, 480 }
};
u1.STEPS_LAYER = "layers_2";
u1.STEPS = {
    [1] = { { 9, 7, 30 }, { 11, 7, 30 }, { 10, 8, 30 }, { 9, 9, 30 }, { 11, 9, 30 } },
    [18] = { { 8, 5, 18 }, { 9, 5, 20 } },
    [30] = { { 19, 4, 30 } },
    [97] = { { 9, 8, 2 }, { 10, 8, 4 }, { 9, 9, 14 }, { 10, 9, 16 }, { 17, 6, 2 }, { 18, 6, 4 }, { 17, 7, 14 }, { 18, 7, 16 }, { 19, 5, 2 }, { 20, 5, 4 }, { 19, 6, 14 }, { 20, 6, 16 }, { 19, 7, 52 }, { 20, 7, 64 }, { 21, 3, 2, "layers_3" }, { 22, 3, 4, "layers_3" }, { 21, 4, 14, "layers_3" }, { 22, 4, 16, "layers_3" } },
    [105] = { { 8, 1, 30 }, { 8, 2, 30 }, { 8, 3, 30 }, { 8, 4, 30 }, { 8, 5, 30 }, { 8, 6, 30 }, { 8, 7, 30 }, { 8, 8, 30 }, { 8, 9, 30 }, { 8, 10, 30 } },
    [136] = { { 19, 5, 2 }, { 20, 5, 4 }, { 19, 6, 14 }, { 20, 6, 16 } },
    [137] = { { 16, 2, 30 }, { 16, 3, 30 }, { 16, 4, 30 }, { 16, 5, 30 }, { 16, 6, 30 }, { 16, 7, 30 } }
};
local u88 = setmetatable({}, {
    __mode = "k"
});

function u1.area(p89) -- Line: 759
    -- upvalues: u1 (copy), u88 (copy)
    local v90;

    if p89 then
        v90 = u1.AREA_MONSTERS[p89.area];
    else
        v90 = p89;
    end;

    local v91;

    if p89 then
        v91 = u1.STEP_ASIDE[p89.area];
    else
        v91 = p89;
    end;

    local v92;

    if p89 then
        v92 = u1.ARRIVE[p89.area];
    else
        v92 = p89;
    end;

    local v93;

    if p89 then
        v93 = u1.STEPS[p89.area];
    else
        v93 = p89;
    end;

    if not (v90 or (v91 or (v92 or v93))) then
        return p89;
    end;

    if not u88[p89] then
        local table_clone_ret = table.clone(p89);

        if v93 then
            table_clone_ret.tiles = table.clone(p89.tiles);

            for _, v in v93 do
                local v94 = v[4] or u1.STEPS_LAYER;
                local v95 = v[2] + 1;
                local v96;

                if table_clone_ret.tiles[v94] == p89.tiles[v94] then
                    table_clone_ret.tiles[v94] = table.clone(p89.tiles[v94]);

                    if #table_clone_ret.tiles[v94] == 0 then
                        v96 = v;

                        for i, v2 in p89.tiles.layers_0 do
                            table_clone_ret.tiles[v94][i] = table.create(#v2, 255);
                        end;
                    else
                        v96 = v;
                    end;
                else
                    v96 = v;
                end;

                local v97 = table_clone_ret.tiles[v94];

                if v97[v95] == p89.tiles[v94][v95] then
                    v97[v95] = table.clone(v97[v95]);
                end;

                v97[v95][v96[1] + 1] = v96[3];
            end;
        end;

        if v92 then
            local v98 = v92[2];
            table_clone_ret.spawn_x = v92[1];
            table_clone_ret.spawn_y = v98;
        end;

        if v90 then
            table_clone_ret.enemy_kinds = table.clone(v90);
        end;

        if v91 then
            table_clone_ret.npcs = table.clone(p89.npcs);

            for i, v in p89.npcs do
                if v91[v.name] then
                    local table_clone_ret2 = table.clone(v);
                    table_clone_ret2.x = v.x + v91[v.name];
                    table_clone_ret.npcs[i] = table_clone_ret2;
                end;
            end;
        end;

        u88[p89] = table_clone_ret;
    end;

    return u88[p89];
end;

u1.KILLS = { { 1, 8 }, { 5, 14 }, { 10, 20 }, { 20, 30 }, { 50, 50 }, { 100, 75 }, { 132, 91 }, { 225, 93 }, { 270, 84 }, { 330, 78 }, { 400, 73 }, { 490, 70 }, { 650, 73 }, { 1000, 88 } };
u1.KILLS_BEFORE = { { 1, 8 }, { 5, 14 }, { 10, 20 }, { 20, 30 }, { 50, 50 }, { 100, 75 }, { 200, 115 }, { 500, 200 }, { 1000, 300 } };

function u1.killsPerLevel(p99: number, p100: table?) -- Line: 818
    -- upvalues: u1 (copy)
    local v101 = p100 or u1.KILLS;

    if p99 <= v101[1][1] then
        return v101[1][2];
    end;

    for i = 2, #v101 do
        local v102 = v101[i - 1];
        local v103 = v101[i];

        if p99 <= v103[1] then
            return v102[2] + (v103[2] - v102[2]) * math.log(p99 / v102[1]) / math.log(v103[1] / v102[1]);
        end;

        local _ = i;
    end;

    return v101[#v101][2];
end;

function u1.killWeight(p104: number) -- Line: 832
    -- upvalues: u1 (copy)
    return p104 <= 132 and 1 or u1.killsPerLevel(p104, u1.KILLS_BEFORE) / u1.killsPerLevel(p104);
end;

u1.LOOT_MINE = 30;
u1.LOOT_STEAL = 0.3;

function u1.lootWait(p105: number?) -- Line: 843
    -- upvalues: u1 (copy)
    return u1.LOOT_MINE - u1.LOOT_STEAL * math.max(0, (p105 or 1) - 1);
end;

u1.POINTS_PER_LEVEL = 3;
u1.POINTS_AT_ONCE = 100;
u1.MANY_AT_ONCE = 10;
u1.BOOKS_AT_ONCE = 100;
u1.MAX_LEVELS_AT_ONCE = 5;

function u1.gain(p106: number, p107: number, p108: number, p109: number, p110: function) -- Line: 852
    -- upvalues: u1 (copy)
    local v111 = p107 + math.max(0, p108);
    local v112 = 0;

    while p110(p106) <= v111 do
        if u1.MAX_LEVELS_AT_ONCE <= v112 then
            v111 = p110(p106) - 1;
            break;
        end;

        v111 = v111 - p110(p106);
        p106 = p106 + 1;
        v112 = v112 + 1;
    end;

    return p106, v111, p109 + v112 * u1.POINTS_PER_LEVEL, v112 > 0;
end;

function u1.counted(p113: number, p114: number, p115: number, p116: function) -- Line: 869
    -- upvalues: u1 (copy)
    local v117 = -p114 - 1;

    for i = 0, u1.MAX_LEVELS_AT_ONCE do
        v117 = v117 + p116(p113 + i);
        local _ = i;
    end;

    local math_max_ret = math.max(0, v117);

    return math.clamp(p115, 0, math_max_ret);
end;

u1.MISSIONS = {
    ["The Black Hooded Hatchet"] = { 1, 100, 50 },
    ["Get Hambone Apples"] = { 3, 280, 350 },
    ["Get Jim Sanders Some Gear"] = { 5, 350, 600 },
    ["Give Cleveland His Letter"] = { 6, 400, 150 },
    ["Get Brody a Garbage Can Lid"] = { 10, 800, 3000 },
    ["Solve Philbert\'s Puzzle"] = { 12, 1200, 2000 },
    ["Get Gordon Watermelon"] = { 14, 900, 900 },
    ["Complete Albert\'s Puzzle"] = { 18, 1800, 4000 },
    ["Solve Jimmy\'s Puzzle"] = { 20, 2200, 6000 },
    ["Get Scarlet a Hockey Mask"] = { 22, 2200, 8000 },
    ["Find the Cult\'s Hideout"] = { 25, 1000, 500 },
    ["Get Pablo a Monster Skull"] = { 25, 3000, 12000 },
    ["Look Like a Black Hood"] = { 28, 2500, 15000 },
    ["Get Cassie Pumpkin Helmets"] = { 32, 3400, 20000 },
    ["Complete Billbert\'s Puzzle"] = { 40, 4200, 25000 },
    ["Ride a Pet"] = { 40, 2600, 20000 },
    ["Look Like the Lost Warrior"] = { 50, 6000, 50000 },
    ["Reach High Energy Level"] = { 60, 12000, 60000 },
    ["Collect 4 Pets"] = { 65, 8000, 100000 },
    ["Catch Every Fish"] = { 80, 16000, 250000 },
    ["Get Larry Some Paper"] = { 100, 24000, 100000 },
    ["Light Up Bartholomew\'s Shop"] = { 150, 45000, 150000 },
    ["Cool Philbert Down"] = { 270, 120000, 350000 },
    ["Get Tanya Some Turkey"] = { 400, 350000, 600000 },
    ["Mix Doctor Duskin\'s Medicine"] = { 570, 1150000, 1100000 },
    ["Build Kris a Bench"] = { 640, 1700000, 1500000 },
    ["Ask Eclipsus to Move Over"] = { 950, 6500000, 4000000 },
    ["Fix Cactus Carl\'s Costume"] = { 240, 95000, 290000 },
    ["Nail Down Dale\'s Wagon"] = { 300, 155000, 410000 },
    ["Spice Up Clementine\'s Soup"] = { 360, 250000, 540000 },
    ["Find Gus\'s Lost Helmet"] = { 375, 700000, 1000000 },
    ["Show Joshua All Enemies"] = { 650, 1800000, 2000000 }
};
u1.DAILY = table.freeze({
    from = 5,
    worth = 1.5,
    minutes = 10,
    prey = 4,
    weakest = 0.4,
    skilled = 3,
    gather = 5,
    kills = table.freeze({ { 1, 20 }, { 10, 30 }, { 25, 50 }, { 60, 75 }, { 150, 100 } }),
    titles = table.freeze({ { 7, "Monster Hunter" }, { 30, "Helmet Hero" }, { 100, "Helmet Legend" } })
});

function u1.dailyKills(p118: number) -- Line: 929
    -- upvalues: u1 (copy)
    local v119 = 0;

    for _, v in u1.DAILY.kills do
        if v[1] <= p118 then
            v119 = v[2];
        end;
    end;

    return v119;
end;

function u1.dailyTitle(p120: number) -- Line: 939
    -- upvalues: u1 (copy)
    local v121 = nil;

    for i, v in u1.DAILY.titles do
        if v[1] <= p120 then
            v121 = i;
        end;
    end;

    return v121;
end;

function u1.dailyPay(p122: number) -- Line: 950
    -- upvalues: u1 (copy)
    local v123 = u1.dailyKills(p122);
    local v124 = u1.DAILY.worth / u1.killWeight(p122);
    local v125 = v123 * u1.xpAt(p122) * v124;
    local math_floor_ret = math.floor(v125);
    local v126 = v123 * u1.coinsAt(p122) * v124;

    return math_floor_ret, math.floor(v126);
end;

u1.WEEKLY = table.freeze({
    times = 12,
    days = 4,
    worth = 5,
    minutes = 30
});
u1.BADGES = table.freeze({
    level10 = 2000,
    level50 = 60000,
    level140 = 400000,
    gold = 5000,
    lostWarrior = 60000,
    halfPedia = 40000,
    fullPedia = 3000000,
    rider = 25000,
    angler = 250000,
    vulture = 100000,
    carnelia = 150000,
    kreetus = 400000
});
u1.CALENDAR_FROM = 5;
u1.CALENDAR = table.freeze({ {
        coins = 1
    }, {
        coins = 1
    }, {
        minutes = 10
    }, {
        coins = 1.5
    }, {
        coins = 1.5
    }, {
        minutes = 10
    }, {
        coins = 3
    }, {
        coins = 1.5
    }, {
        minutes = 15
    }, {
        coins = 2
    }, {
        coins = 2
    }, {
        minutes = 15
    }, {
        coins = 2
    }, {
        coins = 4
    }, {
        minutes = 15
    }, {
        coins = 2.5
    }, {
        coins = 2.5
    }, {
        minutes = 20
    }, {
        coins = 2.5
    }, {
        coins = 2.5
    }, {
        coins = 5
    }, {
        minutes = 20
    }, {
        coins = 3
    }, {
        coins = 3
    }, {
        minutes = 20
    }, {
        coins = 3
    }, {
        coins = 3
    }, {
        coins = 6
    }, {
        minutes = 30
    }, {
        coins = 8,
        minutes = 60,
        gift = true
    } });
u1.CODES = table.freeze({
    from = 5,
    least = 3,
    long = 20,
    most = 5,
    rest = 60,
    minutes = table.freeze({ 10, 15, 30 }),
    coins = table.freeze({ 1, 2, 4 }),
    days = table.freeze({ 1, 3, 7, 30 })
});

function u1.codeWord(p127) -- Line: 993
    -- upvalues: u1 (copy)
    local v128 = type(p127) ~= "string" and "" or string.upper((string.gsub(p127, "[^%w]", "")));

    if #v128 >= u1.CODES.least and #v128 <= u1.CODES.long then
        return v128;
    end;

    return nil;
end;

u1.POLL = table.freeze({
    from = 5,
    least = 2,
    most = 4,
    question = 80,
    answer = 34,
    shown = 3,
    days = table.freeze({ 1, 3, 7 })
});
u1.REFERRAL = table.freeze({
    level = 25,
    minutes = 30,
    most = 5
});
u1.TITLES = table.freeze({ {
        key = "hunter",
        words = "Monster Hunter",
        how = "Finish all of the day\'s missions on 7 days."
    }, {
        key = "friends",
        words = "Hero Recruiter",
        how = "Bring 5 new friends who reach level 25."
    }, {
        key = "loyal",
        words = "Loyal Hero",
        how = "Open all 30 boxes of the calendar."
    }, {
        key = "hero",
        words = "Helmet Hero",
        how = "Finish all of the day\'s missions on 30 days."
    }, {
        key = "story",
        words = "Mission Master",
        how = "Finish every story mission."
    }, {
        key = "legend",
        words = "Helmet Legend",
        how = "Finish all of the day\'s missions on 100 days."
    } });
u1.DAILY_TITLES = table.freeze({ "hunter", "hero", "legend" });

function u1.titleWords(p129) -- Line: 1027
    -- upvalues: u1 (copy)
    for _, v in u1.TITLES do
        if v.key == p129 then
            return v.words;
        end;
    end;

    return nil;
end;

u1.MISSION_WORDS = {
    ["Get Hambone Apples"] = "Get 6 apples and give them to Hambone, who is poor and hungry.",
    ["Give Cleveland His Letter"] = "Give Cleveland, in Mushroom Village, his letter from Arny.",
    ["Get Gordon Watermelon"] = "Gordon is trying to start a watermelon farm.  Get him 6 watermelons to help him.",
    ["Show Joshua All Enemies"] = "Fill your Hero-pedia up with all the enemies, then report back to Joshua.",
    ["Catch Every Fish"] = "Catch every type of fish in your Hero-pedia and report back to Lamar.  He has never heard of the four from Umbra."
};

function u1.missions(p130) -- Line: 1043
    -- upvalues: u1 (copy)
    local v131 = {};

    for i, v in p130 do
        local v132 = u1.MISSIONS[i];
        local table_clone_ret = table.clone(v);

        if v132 then
            local v133 = v132[3];
            table_clone_ret.xp = v132[2];
            table_clone_ret.money = v133;
        end;

        table_clone_ret.description = u1.MISSION_WORDS[i] or table_clone_ret.description;
        v131[i] = table_clone_ret;
    end;

    return v131;
end;

u1.HELP_FROM = 0.05;
u1.BOSS_HELP_FROM = 0.01;
u1.BOSS_HELP_TIMES = 6;
u1.HELP_TIMES = 2;

function u1.helpShare(p134: number, p135: boolean) -- Line: 1070
    -- upvalues: u1 (copy)
    local v136;

    if p135 then
        v136 = u1.BOSS_HELP_FROM;
    else
        v136 = u1.HELP_FROM;
    end;

    if p134 < v136 then
        return 0;
    end;

    if p135 then
        return math.min(1, p134 + 0.6, p134 * u1.BOSS_HELP_TIMES);
    end;

    return math.min(1, p134 + 0.4, p134 * u1.HELP_TIMES);
end;

function u1.helpXp(p137: number) -- Line: 1078
    -- upvalues: u1 (copy)
    return p137 < u1.BOSS_HELP_FROM and 0 or math.min(1, p137 + 0.36, p137 * 4);
end;

u1.DEATH_LOSS = 0.2;
u1.DEATH_LOSS_HALO = 0.05;
u1.DEATH_KILLS = 100;

function u1.deathLoss(p138: number, p139: number, p140: boolean) -- Line: 1089
    -- upvalues: u1 (copy)
    local math_max_ret = math.max(0, p138);
    local v141;

    if p140 then
        v141 = u1.DEATH_LOSS_HALO;
    else
        v141 = u1.DEATH_LOSS;
    end;

    local math_floor_ret = math.floor(math_max_ret * v141);
    local v142 = u1.DEATH_KILLS / u1.killWeight(p139) * u1.coinsAt(p139);
    local math_floor_ret2 = math.floor(v142 * (p140 and 0.25 or 1));

    return math.min(math_floor_ret, math_floor_ret2);
end;

function u1.moneyAfterDeath(p143: number, p144: boolean, p145: boolean, p146: number) -- Line: 1093
    -- upvalues: u1 (copy)
    if p144 then
        return p143;
    end;

    return p143 - u1.deathLoss(p143, p146, p145);
end;

u1.PVP_SECONDS = 6;
u1.PVP_SWINGS = 2.7;
u1.PVP_READY = 1.5;
u1.PVP_LEAST = 0.25;
u1.PVP_MOST = 2.5;
u1.PVP_BOLT = 1.5;
u1.PVP_GUARD = table.freeze({
    warrior = 0.25,
    mage = 0.25
});

function u1.pvpShot(p147: string?, p148: number) -- Line: 1116
    -- upvalues: u1 (copy)
    return math.floor(p148 * (1 - (u1.PVP_GUARD[p147 or ""] or 0)));
end;

function u1.pvpUsual(p149: number) -- Line: 1119
    local math_max_ret = math.max(1, p149);

    return math_max_ret ^ 2.3 * 1.42, math_max_ret * 0.7 + 10, math.max(0, math_max_ret - 100) * 1.5 + 200;
end;

function u1.pvpPart(p150: number, p151: number, p152: number, p153: number, p154: number, p155: boolean?, p156: boolean?) -- Line: 1128
    -- upvalues: u1 (copy)
    local math_clamp_ret = math.clamp(p151, 0.01, 1);
    local v157, v158, v159 = u1.pvpUsual(p152);
    local v160 = math.max(0, p150) / math_clamp_ret / v157;
    local math_sqrt_ret = math.sqrt(v160);

    if p155 and u1.PVP_MOST < math_sqrt_ret then
        math_sqrt_ret = math_sqrt_ret * math_sqrt_ret / u1.PVP_MOST;
    end;

    local v161 = (math.max(0, p153) + 10) / v158;
    local math_clamp_ret2 = math.clamp(v161, 0.6, p156 and (1 / 0) or 2.5);
    local v162 = math.max(1, p154) / v159;
    local math_sqrt_ret2 = math.sqrt(v162);
    local math_clamp_ret3 = math.clamp(math_sqrt_ret2, 0.8, p156 and (1 / 0) or 3);

    return math_clamp_ret / (u1.PVP_SECONDS * u1.PVP_SWINGS) * math.clamp(math_sqrt_ret / math_clamp_ret2 / math_clamp_ret3, p156 and 0 or u1.PVP_LEAST, p155 and (1 / 0) or u1.PVP_MOST);
end;

u1.PVP_HEAL_PART = 0.2;
u1.PVP_HEAL_SECONDS = 3;
u1.PVP_BONUS = 1.25;
u1.PVP_STAKE = 0.05;
u1.PVP_STAKE_HALO = 0.02;
u1.PVP_STAKE_MOST = 100000;

function u1.pvpStake(p163: number, p164: boolean) -- Line: 1148
    -- upvalues: u1 (copy)
    local v165;

    if p164 then
        v165 = u1.PVP_STAKE_HALO;
    else
        v165 = u1.PVP_STAKE;
    end;

    local v166 = math.max(0, p163) * v165;
    local math_floor_ret = math.floor(v166);

    return math.clamp(math_floor_ret, 0, u1.PVP_STAKE_MOST);
end;

u1.FOOD_DROPS = {
    apple = 6,
    banana = 5,
    watermelon = 3,
    turkey = 1.5
};
u1.BOOK_DROP = 0.05;
u1.DROP_MIN = 0.01;
u1.DROP_MAX = 2.5;
u1.BOSS_DROPS = 40;
u1.BOSS_DROP_MAX = 12;
u1.PRIZES = { {
        enemy = "titanium vulture",
        item = "jet pack",
        percent = 0.4
    }, {
        enemy = "titanium vulture",
        item = "heli pack",
        percent = 0.3
    }, {
        enemy = "Carnelia",
        item = "pink balloon",
        percent = 1
    }, {
        enemy = "Carnelia",
        item = "butterfly wings",
        percent = 0.3
    }, {
        enemy = "giant goo cube",
        item = "balloon pack",
        percent = 0.8
    }, {
        enemy = "giant goo cube",
        item = "wings",
        percent = 0.3
    }, {
        enemy = "Kreetus",
        item = "evil wings",
        percent = 0.3
    }, {
        enemy = "Eclipsus",
        item = "solar wings",
        percent = 0.4
    }, {
        enemy = "Eclipsus",
        item = "claw",
        percent = 0.5
    } };
u1.FOUND = { {
        enemy = "green bouncer",
        item = "big stick"
    }, {
        enemy = "orange crazy",
        item = "clown mask",
        season = "halloween",
        percent = 0.02
    }, {
        enemy = "horned monster",
        item = "frankenstein mask",
        season = "halloween",
        percent = 0.02
    }, {
        enemy = "pumpkin creeper",
        item = "wolf mask",
        season = "halloween",
        percent = 0.02
    }, {
        enemy = "night stalker",
        item = "head wrap",
        season = "halloween",
        percent = 0.02
    }, {
        enemy = "night stalker",
        item = "body wrap",
        season = "halloween",
        percent = 0.02
    }, {
        enemy = "night stalker",
        item = "wrapped legs",
        season = "halloween",
        percent = 0.02
    }, {
        enemy = "penguin",
        item = "santa claus hat",
        season = "christmas",
        percent = 0.02
    }, {
        enemy = "bouncing mushroom",
        item = "party hat",
        season = "newyear",
        percent = 0.05
    } };
u1.SEASONS = table.freeze({
    halloween = {
        from = 1001,
        to = 1101,
        words = "in October"
    },
    christmas = {
        from = 1201,
        to = 101,
        words = "in December"
    },
    newyear = {
        from = 1231,
        to = 104,
        words = "from December 31 to January 3"
    }
});

function u1.inSeason(p167: string?, p168: number) -- Line: 1197
    -- upvalues: u1 (copy)
    local v169;

    if p167 then
        v169 = u1.SEASONS[p167];
    else
        v169 = p167;
    end;

    if not v169 then
        return p167 == nil;
    end;

    local os_date_ret = os.date("!*t", p168);
    local v170 = os_date_ret.month * 100 + os_date_ret.day;
    local v171;

    if v169.from <= v169.to then
        if v169.from <= v170 then
            return v170 <= v169.to;
        end;

        v171 = false;
    else
        v171 = v169.from <= v170 and true or v170 <= v169.to;
    end;

    return v171;
end;

u1.EVENT_ONLY = table.freeze({
    ["bucket helmet"] = true
});
u1.OWNER_ONLY = table.freeze({
    ["spider hood"] = true
});
u1.MATERIALS = table.freeze({
    noctopus = {
        ["moon ink"] = 10
    },
    gargolem = {
        ["umbra crystal"] = 10
    },
    lunatick = {
        ["lunar shell"] = 10
    },
    Eclipsus = {
        ["sun core"] = 45,
        ["moon ink"] = 30,
        ["umbra crystal"] = 30,
        ["lunar shell"] = 30
    },
    cactusk = {
        ["cactus needle"] = 10
    },
    scavrat = {
        ["scavrat tooth"] = 10
    },
    scorpinch = {
        ["scorpinch stinger"] = 10
    },
    Wormungus = {
        ["worm tooth"] = 45,
        ["scavrat tooth"] = 30,
        ["scorpinch stinger"] = 30
    }
});
u1.DROP_BACK = table.freeze({
    level = 100,
    most = 2.2
});

function u1.dropBack(p172: number, p173: number) -- Line: 1230
    -- upvalues: u1 (copy)
    if p172 < u1.DROP_BACK.level then
        return 1;
    end;

    local v174 = u1.killWeight(p173);

    return math.clamp(v174, 1, u1.DROP_BACK.most);
end;

function u1.dropPercent(p175: string, p176: number, p177: number, p178: boolean) -- Line: 1235
    -- upvalues: u1 (copy)
    local v179 = u1.FOOD_DROPS[p175];

    if not v179 then
        if string.sub(p175, 1, 8) == "book of " then
            v179 = u1.BOOK_DROP;
        else
            local v180 = 150 / (math.max(4, p177 * 0.15) * u1.killsPerLevel(p177, u1.KILLS_BEFORE));
            local v181 = math.max(1, p176) / p177;
            local v182;

            if v181 < 1 then
                v182 = v181 ^ (-1.2);
            else
                v182 = v181 ^ (-2);
            end;

            local v183 = p178 and 1 or u1.dropBack(p176, p177);
            v179 = math.clamp(v180 * v182 * v183, u1.DROP_MIN, u1.DROP_MAX);
        end;
    end;

    if p178 then
        v179 = math.min(u1.BOSS_DROP_MAX, v179 * u1.BOSS_DROPS);
    end;

    return math.floor(v179 * 100 + 0.5) / 100;
end;

function u1.dropWins(p184: number, p185: boolean?, p186: number?, p187: number?) -- Line: 1255
    local v188 = p184 * 100 * (p185 and 2 or 1) * (math.max(0, p186 or 0) / 100 + 1) * (p187 or 1) - 1e-6;
    local math_ceil_ret = math.ceil(v188);

    return math.clamp(math_ceil_ret, 0, 10000);
end;

u1.DROP_PART = table.freeze({
    ["block bot"] = 0.7,
    Wormungus = 0.9
});
u1.RARE_FIND = 0.25;

function u1.drops(p189: any, p190: function) -- Line: 1270
    -- upvalues: u1 (copy)
    local v191 = {};

    for _, v in p189 do
        local table_clone_ret = table.clone(v);
        local v192 = u1.monster[v.enemy];

        if v192 and v.item ~= "tickets" then
            table_clone_ret.percent = u1.dropPercent(v.item, p190(v.item), v192.level, u1.BOSSES[v.enemy] == true);
            local v193 = u1.MATERIALS[v.enemy];
            table_clone_ret.percent = v193 and v193[v.item] or table_clone_ret.percent;
            local v194 = u1.DROP_PART[v.enemy];

            if v194 and (not u1.FOOD_DROPS[v.item] and string.sub(v.item, 1, 8) ~= "book of ") then
                table_clone_ret.percent = math.floor(table_clone_ret.percent * v194 * 100 + 0.5) / 100;
            end;
        end;

        table.insert(v191, table_clone_ret);
    end;

    for i, v in u1.FOUND do
        local v195 = u1.monster[v.enemy];
        local v196 = {
            amount = 1,
            enemy = v.enemy,
            item = v.item,
            percent = v.percent or u1.dropPercent(v.item, p190(v.item), v195.level, false),
            position = 900 + i,
            season = v.season
        };
        table.insert(v191, v196);
    end;

    for i, v in u1.PRIZES do
        local table_clone_ret = table.clone(v);
        table_clone_ret.position = 1000 + i;
        table.insert(v191, table_clone_ret);
    end;

    return v191;
end;

u1.ACCESSORIES = {
    ["monkey tail"] = {
        cost = 25000,
        defense = 8
    },
    ["pink balloon"] = {
        cost = 60000,
        defense = 10
    },
    ["red cape"] = {
        cost = 150000,
        defense = 30
    },
    ["dino tail"] = {
        cost = 250000,
        defense = 50,
        power = 8,
        level = 30
    },
    ["balloon pack"] = {
        cost = 400000,
        defense = 22
    },
    ["jet pack"] = {
        cost = 2500000,
        defense = 45
    },
    ["heli pack"] = {
        cost = 4000000,
        defense = 85
    },
    wings = {
        cost = 6000000,
        defense = 110
    },
    ["butterfly wings"] = {
        cost = 7500000,
        defense = 120
    },
    ["evil wings"] = {
        cost = 10000000,
        defense = 135
    }
};
u1.WEAPON_COSTS = {
    claw = 22000000
};
u1.ONE_AT_A_TIME = table.freeze({
    fishnet = true,
    chainsaw = true
});
u1.CHOPPERS = {
    ["fireman hatchet"] = 2,
    ["log splitting axe"] = 3,
    ["single battle axe"] = 2,
    ["ancient battle axe"] = 2,
    ["axe of minions"] = 2,
    ["barbarian axe of fire"] = 2,
    ["mummified axe"] = 2,
    ["beholder axe"] = 3,
    ["brooding fire axe"] = 3,
    ["frozen mithril axe"] = 4
};
u1.HELMETS = {
    ["chicken hat"] = {
        luck = 0
    }
};
u1.WEAPON_POWER = {
    ["airsoft gun"] = { 2, 5 },
    ["paintball gun"] = { 4, 7 },
    ["bb gun"] = { 6, 9 },
    ["potato gun"] = { 15, 23 },
    handgun = { 22, 37 },
    revolver = { 32, 44 },
    mac10 = { 23, 28 },
    mp5 = { 33, 42 },
    shotgun = { 84, 114 },
    ["tommy gun"] = { 45, 56 },
    M16 = { 39, 50 },
    ["es c90"] = { 32, 41 },
    ak47 = { 49, 62 },
    ["sniper rifle"] = { 233, 291 },
    ["xm8 rifle"] = { 62, 82 },
    ["machine gun"] = { 55, 71 },
    chaingun = { 48, 59 },
    bazooka = { 204, 243 },
    ["rayon gun"] = { 114, 138 },
    ["skullcrusher gun"] = { 105, 130 },
    ["beholder gun"] = { 102, 114 },
    ["kreeton gun"] = { 85, 103 },
    ["enforcer gun"] = { 124, 150 },
    ["skull bone gun"] = { 112, 140 },
    ["radiator gun"] = { 171, 229 },
    corruptor = { 223, 297 },
    ["neoplasti blaster"] = { 370, 490 },
    ["kreeton cutter"] = { 128, 182 }
};
u1.BLADE_FROM = 90;
u1.BLADE_ALL = 160;
u1.BLADE_MORE = 0.3;

function u1.bladePart(p197: number) -- Line: 1363
    -- upvalues: u1 (copy)
    return 1 + u1.BLADE_MORE * math.clamp((p197 - u1.BLADE_FROM) / (u1.BLADE_ALL - u1.BLADE_FROM), 0, 1);
end;

local function weaponChanges() -- Line: 1366
    -- upvalues: u1 (copy)
    local table_clone_ret = table.clone(u1.WEAPON_COSTS);

    for i in u1.WEAPON_POWER do
        table_clone_ret[i] = true;
    end;

    for i in u1.CHOPPERS do
        table_clone_ret[i] = true;
    end;

    return table_clone_ret;
end;

u1.ITEM_TEXTS = {
    claw = { "A rare, novelty claw that is only obtainable from the slot machine.", "A rare, novelty claw. Eclipsus scratches his back with it." },
    ["item vendor"] = { "Used to sell items in Mushroom Village Trade District.", "Use it on the ground in the Mushroom Trading District. It is your own shop there for 2 weeks, on every server, also while you are away." },
    ["heli pack"] = { "gives your the", "gives you the" },
    ["hydro tech boot"] = { "water proof", "waterproof" },
    ["hydro tech legs"] = { "wearers legs", "wearer\'s legs" },
    ["hydro tech staff"] = { "advanced piece wand", "advanced staff" },
    ["jungle wood"] = { "due to is good", "due to its good" },
    ["angelic bow"] = { "It is be ONLY used", "It is to be used ONLY" },
    ["atomic legs"] = { "partcles", "particles" },
    ["beat cargo pants"] = { "go good a beat", "go good with a beat" },
    ["beat trench coat"] = { "A old rugged", "An old, rugged" },
    ["bladed armor"] = { "Require pure mastery to use, or else the person wearing will", "Requires pure mastery to use, or else the person wearing it will" },
    ["bladed shield"] = { "Blades around the outer edge, and", "With blades around the outer edge and" },
    ["bouncer hat"] = { "noobs first", "noob\'s first" },
    ["bronze dagger"] = { " Used by", "Used by" },
    ["chestnut wood"] = { "chesnut", "chestnut" },
    ["coal blazer"] = { "3rd degrees burns", "3rd degree burns" },
    ["colored wood"] = { "It\'s color", "Its color" },
    ["corruption helmet"] = { "It\'s material is that of an ancient decent", "Its material is of ancient descent" },
    ["cowboy knight helmet"] = { "cowboy have stitched", "cowboy hat stitched" },
    ["cyro armor"] = { "It\'s temperature", "Its temperature" },
    ["cyro helmet"] = { "the wearers head", "the wearer\'s head" },
    ["cyro legs"] = { "It\'s steel is so cold your skin will crack off when touching it.  That is, if your not", "Its steel is so cold your skin will crack off when touching it.  That is, if you\'re not" },
    ["darkane staff"] = { "they can fly out of the weilders hand never", "it can fly out of the wielder\'s hand, never" },
    ["divine armor"] = { "as you wear it", "as you wear it." },
    ["evolution crystal"] = { "to evolve", "to evolve." },
    ["eye patch"] = { "in your one eye making", "in one eye, making" },
    ["enforcer legs"] = { "legs has been", "legs have been" },
    ["gemstone wand"] = { "Possess and ultra", "Possesses an ultra" },
    ["ghillie legs"] = { "woodsman", "woodsmen" },
    ["god blade"] = { "earths crust", "earth\'s crust" },
    ["god shield"] = { "Helps gives the", "Gives the" },
    ["kreeton gun"] = { "it\'s bullets", "its bullets" },
    ["magma boot"] = { "boot it putting", "boot is putting" },
    ["magma legs"] = { "scare off pray", "scare off prey" },
    ["magma shield"] = { "defense buff", "defense buff." },
    ["maple tree log"] = { "from it\'s lava", "from its lava" },
    ["mexican pants"] = { "little string dangling", "little strings dangling" },
    ["millennium legs"] = { "that speculated", "that are speculated" },
    ["mithril armor"] = { "it so heavy", "it is so heavy" },
    ["mithril helmet"] = { "the worlds most", "the world\'s most" },
    ["mystic tribal bow"] = { "made from elite tribal warriors.  Made with incredibly strong material, it also seems to to hold", "made by elite tribal warriors.  Made with incredibly strong material, it also seems to hold" },
    ["mystical tribal legs"] = { "from an ancient tribe", "by an ancient tribe" },
    ["night glow bow"] = { "shot easy", "shot easily" },
    ["phantom hood"] = { "so intense if", "so intense that if" },
    ["repguana armor"] = { "Lightweight highly", "Lightweight, highly" },
    ["snow covered wood"] = { "The cold remains snow", "The snow remains cold" },
    ["xm8 rifle"] = { "very expensive highly", "very expensive, highly" },
    ["mystical tribal boot"] = { "Mystical material boot must", "This boot of mystical material must" },
    ["neoplasti helmet"] = { "thats technology", "whose technology" },
    ["pet hydro tech helmet"] = { "your pets precious", "your pet\'s precious" },
    ["pet valor helmet"] = { "the pets eyes", "the pet\'s eyes" },
    ["prey legs"] = { "build for battle", "built for battle" },
    ["red mushroom cube"] = { "squichy", "squishy" },
    ["serpent wand"] = { "levels magic", "levels of magic" },
    ["skull bone gun"] = { "but it strongly", "but it is strongly" },
    sledgehammer = { " Used in the construction of Wooden Village", "Used in the construction of the Wooden Plains" },
    ["bucket helmet"] = { " Dropped by Robby.", "" },
    ["indian wand"] = { "sacred Indian rituals", "sacred spirit rituals" },
    ["sorcerer copter hat"] = { "pair of of specs", "pair of specs" },
    ["steel masked helmet"] = { "area if made", "area is made" },
    ["tropical tree log"] = { "Is smells", "It smells" },
    ["wolf mask"] = { "for halloween.  Om my gosh", "for Halloween.  Oh my gosh" },
    ["wrangler armor"] = { "flex and they shoot", "flex as they shoot" },
    ["green spawn ball"] = { "it can spawn green bouncers, green walkers, and purple goos", "it calls the monsters that live there" },
    banana = { "Heals 100 MP and 20 health.", "Heals 20 health and 100 MP (200 from level 101 on, 300 from 201 on, and so on)." },
    turkey = { "and 100 MP.", "and 100 MP (200 from level 101 on, 300 from 201 on, and so on)." },
    watermelon = { "and 50 MP.", "and 50 MP (100 from level 101 on, 150 from 201 on, and so on)." },
    claw = { "novelty claw that is only obtainable from the slot machine", "novelty claw" }
};

local function corrected(p198: string, p199: string) -- Line: 1451
    -- upvalues: u1 (copy)
    local v200 = u1.ITEM_TEXTS[p198];
    local v201, v202;

    if v200 then
        v201, v202 = string.find(p199, v200[1], 1, true);
    else
        v201 = nil;
        v202 = nil;
    end;

    if v201 then
        return string.sub(p199, 1, v201 - 1) .. v200[2] .. string.sub(p199, v202 + 1);
    end;

    return p199;
end;

local function textChanges() -- Line: 1463
    -- upvalues: u1 (copy)
    local table_clone_ret = table.clone(u1.CHOPPERS);

    for i in u1.ITEM_TEXTS do
        table_clone_ret[i] = table_clone_ret[i] or true;
    end;

    return table_clone_ret;
end;

local u203 = setmetatable({}, {
    __mode = "k"
});

function u1.items(p204: string, p205: any) -- Line: 1474
    -- upvalues: u1 (copy), NewGear (copy), u203 (copy)
    local v206;

    if p204 == "accStats" then
        v206 = u1.ACCESSORIES;
    elseif p204 == "helmetStats" then
        v206 = u1.HELMETS;
    elseif p204 == "weaponStats" then
        v206 = table.clone(u1.WEAPON_COSTS);

        for i in u1.WEAPON_POWER do
            v206[i] = true;
        end;

        for i in u1.CHOPPERS do
            v206[i] = true;
        end;
    elseif p204 == "fishTable" then
        v206 = u1.FISH_STATS;
    elseif p204 == "itemDescs" then
        v206 = table.clone(u1.CHOPPERS);

        for i in u1.ITEM_TEXTS do
            v206[i] = v206[i] or true;
        end;
    else
        v206 = nil;
    end;

    local v207 = NewGear.tables[p204];

    if not (v206 or v207) then
        return p205;
    end;

    if u203[p205] then
        return u203[p205];
    end;

    local table_clone_ret = table.clone(p205);

    for i, v in v207 or {} do
        table_clone_ret[i] = v;
    end;

    for i, v in v206 or {} do
        local v208 = table_clone_ret[i];

        if v208 then
            local table_clone_ret2 = table.clone(v208);
            local v209;

            if p204 == "accStats" or p204 == "helmetStats" then
                v209 = i;

                for i2, v2 in v do
                    table_clone_ret2[i2] = v2;
                end;
            elseif p204 == "fishTable" then
                local v210 = v[2];
                table_clone_ret2.worth = v[1];
                table_clone_ret2.heal = v210;
                v209 = i;

                for i2, v2 in v[3] do
                    table_clone_ret2[i2] = v2;
                end;
            elseif p204 == "weaponStats" then
                table_clone_ret2.chopMultiplier = u1.CHOPPERS[i];
                table_clone_ret2.cost = u1.WEAPON_COSTS[i] or table_clone_ret2.cost;
                local v211 = u1.WEAPON_POWER[i];

                if v211 then
                    local v212 = v211[2];
                    table_clone_ret2.minDamage = v211[1];
                    table_clone_ret2.maxDamage = v212;
                    v209 = i;
                else
                    v209 = i;
                end;
            else
                local v213 = tostring(table_clone_ret2.description or "");
                local v214 = u1.ITEM_TEXTS[i];
                local v215, v216;

                if v214 then
                    v215, v216 = string.find(v213, v214[1], 1, true);
                else
                    v215 = nil;
                    v216 = nil;
                end;

                if v215 then
                    v213 = string.sub(v213, 1, v215 - 1) .. v214[2] .. string.sub(v213, v216 + 1);
                end;

                if v ~= true then
                    v213 = v213 .. (v213 == "" and "" or " ") .. "Chops trees " .. v .. " times as fast.";
                end;

                table_clone_ret2.description = v213;
                v209 = i;
            end;

            table_clone_ret[v209] = table_clone_ret2;
        end;
    end;

    for i, v in p204 ~= "weaponStats" and {} or table_clone_ret do
        local v217 = (v.magic or v.range) and 1 or u1.bladePart(tonumber(v.level) or 1);

        if v217 > 1 and (tonumber(v.maxDamage) or 0) > 0 then
            local table_clone_ret2 = table.clone(v);
            local math_floor_ret = math.floor(v.minDamage * v217 + 0.5);
            local math_floor_ret2 = math.floor(v.maxDamage * v217 + 0.5);
            table_clone_ret2.minDamage = math_floor_ret;
            table_clone_ret2.maxDamage = math_floor_ret2;
            table_clone_ret2.bladePart = v217;
            table_clone_ret[i] = table_clone_ret2;
        end;
    end;

    u203[p205] = table_clone_ret;

    return table_clone_ret;
end;

u1.MP_REST = 0.03;
u1.MP_REST_LEAST = 3;

function u1.mpRegen(p218: number, p219: number, p220: number?) -- Line: 1541
    -- upvalues: u1 (copy), Formulas (copy)
    local v221 = u1.MP_REST_LEAST * Formulas.mpScale(p220 or 1);
    local math_floor_ret = math.floor(u1.MP_REST * p218);

    return math.max(v221, math_floor_ret) + (p219 <= 1 and 0 or p219 * 3);
end;

u1.PET_BASE = 100;
u1.PET_POWER = 5;
u1.PET_FORMS = { 1, 1.1, 1.2 };
u1.PET_TOUCH = 0.04;
u1.PET_LUCK = 10;
u1.PET_SHARES = table.freeze({ 0, 10, 25, 40, 55, 70, 100 });
u1.PET_SHARES_PAID = table.freeze({
    [0] = true,
    [10] = true,
    [70] = true,
    [100] = true
});
u1.PET_SHARE = 25;
u1.PET_DEFENSE = 8;
u1.PET_GREAT = 0.02;
u1.PET_GREAT_MORE = 0.1;
u1.PET_GREAT_FULL = 15;
u1.PET_BEST = 0.12;
u1.PET_TWO = 0.15;

function u1.petRise(p222: number, p223: number) -- Line: 1579
    -- upvalues: u1 (copy)
    return 1 + u1.PET_TWO * p223 + p223 * p223 * (math.clamp(p222 / u1.PET_GREAT_FULL, 0, 1) * 0.149 + 0.05);
end;

function u1.petGreat(p224: number, p225: number) -- Line: 1582
    -- upvalues: u1 (copy)
    return p225 * p225 * (u1.PET_GREAT + u1.PET_GREAT_MORE * math.clamp(p224 / u1.PET_GREAT_FULL, 0, 1));
end;

u1.PET_HEALTH_GREAT = 0.08;
u1.PET_HEALTH_LEAST = 0.42;
u1.PET_HEALTH_MOST = 1.64;
u1.PET_HEALTH_USUAL = table.freeze({ 0.0375, 0.0825 });

function u1.petHit(p226: number, p227: number, p228: number?) -- Line: 1594
    -- upvalues: u1 (copy)
    local v229 = u1.PET_BASE + u1.PET_POWER * math.max(0, p226);
    local v230 = v229 * v229 / math.max(1, p227) * (u1.PET_FORMS[p228 or 1] or 1);
    local math_floor_ret = math.floor(0.075 * v230);
    local math_max_ret = math.max(1, math_floor_ret);
    local math_floor_ret2 = math.floor(0.125 * v230);

    return math_max_ret, math.max(1, math_floor_ret2);
end;

function u1.petTouch(p231: number, p232: number) -- Line: 1600
    -- upvalues: u1 (copy)
    local math_max_ret = math.max(0, p231);

    if math_max_ret == 0 then
        return 0;
    end;

    local v233 = u1.PET_TOUCH * math_max_ret * math_max_ret / (math_max_ret + u1.PET_DEFENSE * math.max(0, p232));

    return math.floor(v233);
end;

u1.REGROW_SECONDS = 90;
u1.TREES = table.freeze({
    ["palm tree log"] = "Palm trees grow around Wooden Plains and Tropical Beach.",
    ["goof tree log"] = "Goof trees grow around Fairyville.",
    ["robot tree log"] = "Robot trees stand around Robo City.",
    ["purple tree log"] = "Purple trees grow in the Wastelands.",
    ["thorn tree log"] = "Thorn trees grow around Repguana Sanctuary.",
    ["red mushroom log"] = "Red mushrooms grow around Squishy Forest.",
    ["blue mushroom log"] = "Blue mushrooms grow around Mushroom Village.",
    ["dead tree log"] = "Dead trees stand around Haunted Woods.",
    ["jungle tree log"] = "Jungle trees grow around Plant Swamp.",
    ["pine tree log"] = "Pine trees grow around Craftsman Falls.",
    ["snowy tree log"] = "Snowy trees grow around Snowy Flatts.",
    ["tropical tree log"] = "Tropical trees grow around Petropolis.",
    ["chestnut tree log"] = "Chestnut trees grow around the Arena.",
    ["maple tree log"] = "Maple trees grow in the Lava Lands, past Repguana Sanctuary.",
    ["weeping willow log"] = "Weeping willows grow around Acid Village, past the Lava Lands.",
    ["cloud tree log"] = "Cloud trees grow around Sky Kingdom, past Acid Village.",
    ["moon tree log"] = "Moon trees grow in Umbra, past Acid Village.",
    ["cactus tree log"] = "They grow in Drybone Desert, past the Drowning Pool."
});
u1.FISH_RESPAWN_SECONDS = 30;
u1.FISH_SIGHT = 6;
u1.FISH_CURIOUS = 0.25;
u1.SHINY_ODDS = 120;
u1.SHINY_SURE = 120;
u1.FISH = table.freeze({
    [1] = { "sliver", "puffer", "clipper", "pootnick" },
    [2] = { "swerm", "shroomer", "mufungi", "mushroom coy", "shroom serpent" },
    [3] = { "swerm", "shroomer", "mufungi", "mushroom coy", "shroom serpent" },
    [4] = { "furry feen", "hairloom", "hertle", "lion fish" },
    [5] = { "spud", "flipper", "coconut fish" },
    [7] = { "plant bacteria", "plant fungus", "root fish", "mud fish", "glopper", "omate", "stagnant scum" },
    [8] = { "pootnick", "mud fish", "glopper", "omate", "root fish" },
    [9] = { "snow fish", "ice fish" },
    [10] = { "metal guppy", "iron minnow", "peep fish", "sharktooth", "glowshine", "subordinate" },
    [11] = { "dark tadpole", "evil pupe", "dark toad", "dark reaper", "beholder guppy", "krimper" },
    [12] = { "spud", "flipper", "coconut fish" },
    [13] = { "spud", "flipper", "greenspot" },
    [14] = { "pumpkin shell fish", "pumphin" },
    [15] = { "mud fish", "glopper", "omate" },
    [16] = { "plant bacteria", "plant fungus", "greenspot" },
    [17] = { "lava spud", "lava reef fish", "flame coy" },
    [21] = { "plant bacteria", "stagnant scum" },
    [31] = { "star minnow", "crescent fin", "dusk eel", "eclipse angler" },
    [29] = { "hairloom", "hertle", "lion fish" }
});
u1.FISH_ALSO = table.freeze({
    [5] = { "coconut fish" }
});

function u1.fishOf(p234: number, p235: number?) -- Line: 1676
    -- upvalues: u1 (copy)
    local v236 = u1.FISH[p234] or {};

    if p235 then
        p235 = u1.FISH_ALSO[p235];
    end;

    if not p235 then
        return v236;
    end;

    local table_clone_ret = table.clone(v236);

    for _, v in p235 do
        table.insert(table_clone_ret, v);
    end;

    return table_clone_ret;
end;

u1.FISH_STATS = table.freeze({
    sliver = { 110, 360, {
            range = 2
        } },
    clipper = { 110, 370, {
            range = 1,
            health = 10
        } },
    pootnick = { 190, 430, {
            artillery = 2
        } },
    puffer = { 200, 440, {
            power = 1,
            health = 10
        } },
    swerm = { 110, 370, {
            artillery = 1,
            magic = 1
        } },
    shroomer = { 150, 400, {
            magic = 1,
            defense = 1
        } },
    mufungi = { 270, 430, {
            magic = 2
        } },
    ["shroom serpent"] = { 1800, 1050, {
            magic = 5
        } },
    ["mushroom coy"] = { 3000, 1550, {
            magic = 5,
            artillery = 2,
            MP = 10
        } },
    ["furry feen"] = { 160, 410, {
            power = 1,
            health = 10
        } },
    hairloom = { 290, 440, {
            artillery = 2
        } },
    hertle = { 520, 670, {
            artillery = 2,
            defense = 1
        } },
    ["lion fish"] = { 3000, 1650, {
            artillery = 6,
            health = 20
        } },
    spud = { 110, 360, {
            power = 2
        } },
    flipper = { 210, 410, {
            power = 1,
            range = 1
        } },
    ["coconut fish"] = { 780, 700, {
            artillery = 2,
            health = 10
        } },
    greenspot = { 3000, 1500, {
            range = 5
        } },
    ["mud fish"] = { 290, 540, {
            artillery = 1,
            health = 10
        } },
    glopper = { 390, 570, {
            artillery = 1,
            defense = 1
        } },
    ["plant bacteria"] = { 480, 600, {
            range = 1,
            magic = 1
        } },
    ["plant fungus"] = { 810, 840, {
            range = 2,
            magic = 1
        } },
    ["root fish"] = { 1200, 1000, {
            artillery = 2,
            defense = 1
        } },
    omate = { 1600, 1050, {
            range = 1,
            artillery = 1,
            defense = 1
        } },
    ["stagnant scum"] = { 2900, 1400, {
            range = 3,
            MP = 20
        } },
    ["snow fish"] = { 330, 490, {
            magic = 1,
            MP = 10
        } },
    ["ice fish"] = { 920, 800, {
            magic = 2,
            MP = 10
        } },
    ["pumpkin shell fish"] = { 300, 500, {
            power = 1,
            defense = 1
        } },
    pumphin = { 830, 800, {
            power = 2,
            health = 10
        } },
    ["metal guppy"] = { 500, 700, {
            power = 1,
            defense = 1
        } },
    ["peep fish"] = { 540, 710, {
            power = 1,
            artillery = 1
        } },
    ["iron minnow"] = { 770, 720, {
            power = 1,
            range = 1
        } },
    sharktooth = { 4900, 1600, {
            power = 4,
            defense = 1
        } },
    glowshine = { 5000, 1650, {
            power = 1,
            magic = 2,
            MP = 20
        } },
    subordinate = { 12000, 3000, {
            power = 6,
            magic = 3,
            defense = 3
        } },
    ["dark tadpole"] = { 650, 860, {
            power = 1,
            range = 1
        } },
    ["dark toad"] = { 1200, 900, {
            power = 1,
            health = 10
        } },
    ["evil pupe"] = { 1400, 920, {
            power = 1,
            magic = 1
        } },
    ["beholder guppy"] = { 2400, 1400, {
            power = 2,
            magic = 1
        } },
    krimper = { 6000, 2000, {
            power = 3,
            range = 2
        } },
    ["dark reaper"] = { 11000, 3300, {
            power = 5,
            magic = 5
        } },
    ["lava spud"] = { 1300, 1250, {
            power = 1,
            range = 1
        } },
    ["lava reef fish"] = { 1600, 1350, {
            power = 1,
            health = 10
        } },
    ["flame coy"] = { 4000, 2000, {
            power = 2,
            magic = 1
        } },
    ["star minnow"] = { 5600, 2100, {
            range = 1,
            magic = 1
        } },
    ["crescent fin"] = { 12000, 3000, {
            defense = 2,
            health = 10
        } },
    ["dusk eel"] = { 30000, 4800, {
            power = 2,
            artillery = 3
        } },
    ["eclipse angler"] = { 90000, 9000, {
            power = 3,
            range = 2,
            magic = 3,
            artillery = 2
        } }
});
u1.NEW_FISH = table.freeze({
    ["star minnow"] = true,
    ["crescent fin"] = true,
    ["dusk eel"] = true,
    ["eclipse angler"] = true
});
u1.FISH_GAINS = table.freeze({ { "power", 1 }, { "range", 1 }, { "magic", 1 }, { "artillery", 1 }, { "defense", 1 }, { "health", 10 }, { "MP", 10 } });

function u1.fishPoints(p237) -- Line: 1765
    -- upvalues: u1 (copy)
    local v238 = 0;

    for _, v in u1.FISH_GAINS do
        v238 = v238 + (tonumber(p237[v[1]]) or 0) / v[2];
    end;

    return v238;
end;

function u1.occurrence(p239: number) -- Line: 1772
    return p239 <= 5 and "very rare" or (p239 < 15 and "rare" or (p239 < 50 and "uncommon" or "common"));
end;

function u1.addGain(p240: any, p241: string, p242: number) -- Line: 1777
    if p241 == "health" then
        p240.totalHp = (p240.totalHp or 0) + p242;

        if (p240.hp or 0) > 0 then
            p240.hp = p240.hp + p242;
        end;
    else
        if p241 == "MP" then
            p240.totalMp = (p240.totalMp or 0) + p242;
            p240.mp = (p240.mp or 0) + p242;

            return;
        end;

        p240[p241] = (p240[p241] or 0) + p242;
    end;
end;

function u1.treeDamage(p243: number, p244: number) -- Line: 1792
    local math_max_ret = math.max(1, p243);
    local v245 = ((math_max_ret - 1) * 5 + 62 + math.floor(math_max_ret * math_max_ret / 40)) * math.max(1, p244);

    return math.min(5000, v245);
end;

u1.SHOTS_CHOP = 3.75;
u1.CAST_TICKS = 9;

function u1.shotChop(p246: number, p247: number) -- Line: 1804
    -- upvalues: u1 (copy)
    local v248 = u1.SHOTS_CHOP * math.max(1, p246) / 30 / math.max(1, p247);

    return math.min(1, v248);
end;

function u1.chopXp(p249: number) -- Line: 1810
    local v250 = math.max(1, p249) / 3;

    return math.floor(v250) + 6;
end;

function u1.fishXp(p251: number, p252: number) -- Line: 1815
    local v253 = (math.ceil(p251 / 20) + 5) * ((math.max(1, p252) - 1) / 40 + 1);

    return math.floor(v253);
end;

function u1.gainSkill(p254: number, p255: number, p256: number, p257: function) -- Line: 1821
    local v258 = p255 + math.max(0, p256);
    local v259 = 0;

    while v259 < 5 and p257(p254) <= v258 do
        p254 = p254 + 1;
        v259 = v259 + 1;
    end;

    return p254, v258, v259 > 0;
end;

function u1.fishOrder(u260) -- Line: 1831
    -- upvalues: u1 (copy)
    local v261 = {};

    for i in u260 do
        table.insert(v261, i);
    end;

    table.sort(v261, function(p262, p263) -- Line: 1836
        -- upvalues: u1 (ref), u260 (copy)
        local v264 = u1.fishPoints(u260[p262]);
        local v265 = u1.fishPoints(u260[p263]);

        if v264 ~= v265 then
            return v264 < v265;
        end;

        local v266 = tonumber(u260[p262].rarity) or 0;
        local v267 = tonumber(u260[p263].rarity) or 0;

        if v266 == v267 then
            return p262 < p263;
        end;

        return v267 < v266;
    end);

    return v261;
end;

function u1.monsterOrder() -- Line: 1851
    -- upvalues: u1 (copy)
    local v268 = {};

    for _, v in u1.MONSTERS do
        table.insert(v268, v[1]);
    end;

    table.sort(v268, function(p269, p270) -- Line: 1856
        -- upvalues: u1 (ref)
        return u1.monster[p269].xp < u1.monster[p270].xp;
    end);

    return v268;
end;

u1.TICKETS = {
    ["3000gamemoney"] = 2,
    ["20000gamemoney"] = 8,
    ["100000gamemoney"] = 12,
    ["500000gamemoney"] = 20,
    ["2500000gamemoney"] = 60,
    ["10000000gamemoney"] = 180,
    xpboost = 15,
    xpboost2h = 45,
    xpboost10h = 180,
    xpparty = 50,
    xpguild = 50,
    xpguild12h = 600,
    xpprivate = 750,
    moreitems = 40,
    morestack = 80,
    bankitems = 40,
    permSale = 180,
    guildmoney3x = 900,
    guildroom = 200,
    guildcolor = 75,
    guildflag = 120,
    abilitypointreset = 35,
    halo = 60,
    doublejump = 90,
    teleport = 120,
    doubledrop = 240,
    zombie = 40,
    wardrobe = 80,
    morepets = 80,
    pet2 = 20,
    pet3 = 25,
    pet4 = 30,
    pet5 = 35,
    pet6 = 40,
    pet7 = 45,
    pet8 = 50,
    petxp = 50,
    removecompanion = 10,
    evolutioncrystal = 25,
    manualcontrol = 60,
    enemycontrol = 60,
    orbfocus = 40,
    basichair = 5,
    redhair = 20,
    bullhorn = 6,
    greenspawnball = 10,
    bluespawnball = 6,
    yellowspawnball = 8,
    orangespawnball = 10,
    fishradar = 75,
    baitextend = 40,
    fishnet = 8,
    chainsaw = 10,
    chickensuit = 45,
    monkeytail = 15,
    pinkballoon = 20,
    redcape = 35,
    dinotail = 40,
    balloonpack = 50,
    jetpack = 140,
    helipack = 160,
    wings = 180,
    butterflywings = 200,
    evilwings = 240,
    roboattack = 50,
    roboalert = 40,
    maxenergy = 20,
    itemvendor = 45
};
u1.SHOUT_LONG = 2;
u1.SHOUT_LONG_SECONDS = 30;

function u1.twinPrice(p271: number) -- Line: 1897
    return math.ceil(p271 / 2);
end;

u1.SKIP_LINE = 10;
u1.TICKET_PACKS = { {
        key = "T25",
        tickets = 25,
        robux = 99
    }, {
        key = "T55",
        tickets = 55,
        robux = 199
    }, {
        key = "T120",
        tickets = 120,
        robux = 399
    }, {
        key = "T260",
        tickets = 260,
        robux = 799
    }, {
        key = "T560",
        tickets = 560,
        robux = 1599
    }, {
        key = "T1200",
        tickets = 1200,
        robux = 2999
    }, {
        key = "T2600",
        tickets = 2600,
        robux = 5999
    } };
u1.PASS = table.freeze({
    key = "PASS",
    tickets = 50,
    robux = 399,
    daily = 5,
    days = 30,
    room = 30
});
u1.PET_AWAY = table.freeze({
    least = 600,
    hours = 4,
    passHours = 8,
    perMinute = 1.5
});

function u1.awayHours(p272: boolean?) -- Line: 1926
    -- upvalues: u1 (copy)
    if p272 then
        return u1.PET_AWAY.passHours;
    end;

    return u1.PET_AWAY.hours;
end;

u1.FIRST_PACK_EXTRA = 60;

function u1.firstPackExtra(p273: number) -- Line: 1933
    -- upvalues: u1 (copy)
    return math.min(p273, u1.FIRST_PACK_EXTRA);
end;

u1.TICKET_SALE = table.freeze({
    hours = 24,
    times = 2,
    was = table.freeze({
        T25 = 10,
        T55 = 20,
        T120 = 40,
        T260 = 65,
        T560 = 110,
        T1200 = 180,
        T2600 = 260
    })
});

function u1.saleExtra(p274: string?) -- Line: 1947
    -- upvalues: u1 (copy)
    for _, v in u1.TICKET_PACKS do
        if v.key == p274 then
            return v.tickets * (u1.TICKET_SALE.times - 1);
        end;
    end;

    return 0;
end;

u1.LEVEL_TICKETS = { { 2, 5 }, { 5, 2 }, { 10, 3 }, { 25, 5 }, { 50, 8 }, { 75, 8 }, { 100, 14 }, { 150, 12 }, { 200, 18 }, { 300, 25 }, { 400, 25 }, { 500, 40 }, { 650, 40 }, { 800, 50 }, { 1000, 100 } };
u1.TICKET_TRADE_LEVEL = 50;
u1.TICKET_TRADE_KILLS = 1000;

function u1.levelTickets(p275: number, p276: number) -- Line: 1973
    -- upvalues: u1 (copy)
    local v277 = 0;

    for _, v in u1.LEVEL_TICKETS do
        if p275 < v[1] and v[1] <= p276 then
            v277 = v277 + v[2];
            p275 = v[1];
        end;
    end;

    return v277, p275;
end;

u1.GUILD_COINS = 3;
u1.GUILD_COLORS = table.freeze({ {
        name = "Red",
        hex = 16738910
    }, {
        name = "Orange",
        hex = 16752704
    }, {
        name = "Yellow",
        hex = 16770637
    }, {
        name = "Green",
        hex = 7533146
    }, {
        name = "Aqua",
        hex = 5632208
    }, {
        name = "Sky",
        hex = 6475007
    }, {
        name = "Blue",
        hex = 8824063
    }, {
        name = "Purple",
        hex = 12883455
    }, {
        name = "Pink",
        hex = 16749782
    } });

function u1.guildColor(p278) -- Line: 1996
    -- upvalues: u1 (copy)
    local v279;

    if type(p278) == "number" then
        v279 = u1.GUILD_COLORS[p278];
    else
        v279 = false;
    end;

    if v279 then
        return v279.hex;
    end;

    return nil;
end;

u1.FLAG_CHANGE = 25;
u1.GUILD_KILLS = table.freeze({ 0, 1000, 3000, 8000, 20000, 50000, 100000, 200000, 400000, 800000, 1300000, 2000000, 3000000, 4200000, 5700000, 7500000, 9700000, 12500000, 16000000, 20000000 });
u1.GUILD_LEVEL_XP = 0.01;
u1.GUILD_MATE_XP = 0.05;
u1.GUILD_MATES = 4;
u1.GUILD_SHARE = 0.4;
u1.BOOST_MOST = 70;
u1.BOOST_STEP = 10;

function u1.guildLevel(p280: number) -- Line: 2025
    -- upvalues: u1 (copy)
    local v281 = 1;

    for i, v in u1.GUILD_KILLS do
        if v <= p280 then
            v281 = i;
        end;
    end;

    return v281, u1.GUILD_KILLS[v281], u1.GUILD_KILLS[v281 + 1];
end;

function u1.guildXp(p282: number, p283: number) -- Line: 2034
    -- upvalues: u1 (copy)
    return u1.GUILD_LEVEL_XP * math.clamp(p282, 1, #u1.GUILD_KILLS) + u1.GUILD_MATE_XP * math.clamp(p283, 0, u1.GUILD_MATES);
end;

function u1.boostOk(p284) -- Line: 2038
    -- upvalues: u1 (copy)
    local v285;

    if type(p284) == "number" and (p284 >= 0 and p284 <= u1.BOOST_MOST) then
        v285 = p284 % u1.BOOST_STEP == 0;
    else
        v285 = false;
    end;

    return v285;
end;

function u1.boost(p286) -- Line: 2041
    -- upvalues: u1 (copy)
    if u1.boostOk(p286) then
        return p286;
    end;

    return math.round(u1.GUILD_SHARE * 100);
end;

function u1.boostKeep(p287: number) -- Line: 2044
    -- upvalues: u1 (copy)
    return 1 - math.max(0, p287 / 100 - u1.GUILD_SHARE);
end;

u1.BOOST_NEW = 25;
u1.BOOST_GROWN = 100;
u1.BOOST_LIFT = 2;
u1.BOOST_STANDS = 0.25;
u1.BOOST_FIGHTS = 0.75;

function u1.boostCap(p288: number, p289: boolean) -- Line: 2054
    -- upvalues: u1 (copy)
    local math_clamp_ret = math.clamp((p288 - u1.BOOST_NEW) / (u1.BOOST_GROWN - u1.BOOST_NEW), 0, 1);
    local v290 = u1.BOOST_LIFT + (u1.BOOST_STANDS - u1.BOOST_LIFT) * math_clamp_ret;
    local v291 = u1.xpAt(p288);

    if p289 then
        v290 = math.max(v290, u1.BOOST_FIGHTS);
    end;

    return v291 * v290;
end;

u1.BOOST_MINUTE_NEW = 60;
u1.BOOST_MINUTE_GROWN = 12;

function u1.boostMinute(p292: number) -- Line: 2064
    -- upvalues: u1 (copy)
    if p292 <= u1.BOOST_NEW then
        return (1 / 0);
    end;

    local math_clamp_ret = math.clamp((p292 - u1.BOOST_NEW) / (u1.BOOST_GROWN - u1.BOOST_NEW), 0, 1);

    return u1.xpAt(p292) * (u1.BOOST_MINUTE_NEW + (u1.BOOST_MINUTE_GROWN - u1.BOOST_MINUTE_NEW) * math_clamp_ret);
end;

function u1.guildShare(p293: number, p294: number, p295: number, p296: number?, p297: number?) -- Line: 2073
    -- upvalues: u1 (copy)
    local v298 = p293 * u1.boost(p296) / 100;
    local math_min_ret = math.min(v298, p297 or (1 / 0));
    local v299 = u1.GUILD_MATES / math.max(1, p294);
    local v300 = math_min_ret * math.min(1, v299);

    return math.min(v300, p295);
end;

u1.GUILD_GOAL = table.freeze({ { 10000, 10 }, { 40000, 10 }, { 150000, 20 }, { 500000, 20 } });
u1.GUILD_GOAL_PART = 500;

function u1.guildGoal(p301: number) -- Line: 2085
    -- upvalues: u1 (copy)
    local v302 = 0;

    for i, v in u1.GUILD_GOAL do
        if v[1] <= p301 then
            v302 = i;
        end;
    end;

    return v302;
end;

u1.GUILD_MEMBERS = 40;
u1.GUILD_ROOM = 10;
u1.GUILD_ROOMS = 2;

function u1.guildMost(p303) -- Line: 2100
    -- upvalues: u1 (copy)
    local GUILD_MEMBERS = u1.GUILD_MEMBERS;
    local GUILD_ROOM = u1.GUILD_ROOM;
    local v304 = tonumber(p303) or 0;
    local math_floor_ret = math.floor(v304);

    return GUILD_MEMBERS + GUILD_ROOM * math.clamp(math_floor_ret, 0, u1.GUILD_ROOMS);
end;

u1.XP_BOOST = 2;
u1.XP_BOOST_MOST = 360000;
u1.XP_ALL_SECONDS = 900;
u1.XP_ALL_MOST = 3600;
u1.XP_EVENT_MOST = 259200;
u1.XP_GUILD_SECONDS = 1800;
u1.XP_GUILD_LONG = 43200;
u1.XP_GUILD_MOST = 86400;
u1.XP_HOME_SECONDS = 36000;
u1.XP_HOME_MOST = 360000;
u1.AWAY = table.freeze({
    ["20000gamemoney"] = true
});
u1.ROBO_BY_ITSELF = false;
u1.ROBO_BIRDS = table.freeze({ "bionic bird", "titanium vulture" });

function u1.asksFor(p305: string) -- Line: 2127
    -- upvalues: u1 (copy)
    return u1.ROBO_BY_ITSELF or table.find(u1.ROBO_BIRDS, p305) == nil;
end;

u1.PET_WAKE = table.freeze({
    share = 0.25,
    seconds = 60,
    safe = 3
});
u1.PET_FED_LOVE = 3;
u1.EXTRA_VAULT = {
    {
        key = "morestack",
        label = "Bigger stacks",
        section = "Money and account upgrades",
        enabled = true,
        grant = { "perk", 1 }
    },
    {
        key = "wardrobe",
        label = "Wardrobe",
        section = "Looks",
        enabled = true,
        grant = { "perk", 1 }
    },
    {
        key = "2500000gamemoney",
        label = "2,500,000 money",
        section = "Money and account upgrades",
        enabled = true,
        grant = { "money", 2500000 }
    },
    {
        key = "10000000gamemoney",
        label = "10,000,000 money",
        section = "Money and account upgrades",
        enabled = true,
        grant = { "money", 10000000 }
    },
    {
        key = "xpboost",
        label = "Double XP, 30 minutes",
        section = "Character, travel and loot",
        enabled = true,
        grant = { "xp", 1800 }
    },
    {
        key = "xpboost2h",
        label = "Double XP, 2 hours",
        section = "Character, travel and loot",
        enabled = true,
        grant = { "xp", 7200 }
    },
    {
        key = "xpboost10h",
        label = "Double XP, 10 hours",
        section = "Character, travel and loot",
        enabled = true,
        grant = { "xp", 36000 }
    },
    {
        key = "xpparty",
        label = "Double XP for all",
        section = "Fun",
        enabled = true,
        grant = { "event", "xpparty" }
    },
    {
        key = "xpguild",
        label = "Double XP for the guild, 30 minutes",
        section = "Fun",
        enabled = true,
        grant = { "guildxp", u1.XP_GUILD_SECONDS }
    },
    {
        key = "xpguild12h",
        label = "Double XP for the guild, 12 hours",
        section = "Fun",
        enabled = true,
        grant = { "guildxp", u1.XP_GUILD_LONG }
    },
    {
        key = "xpprivate",
        label = "Double XP for a private server, 10 hours",
        section = "Fun",
        enabled = true,
        grant = { "event", "xpprivate" }
    },
    {
        key = "guildroom",
        label = "Room for 10 more guild members",
        section = "Money and account upgrades",
        enabled = true,
        grant = { "guildroom" }
    },
    {
        key = "guildcolor",
        label = "Guild name color",
        section = "Money and account upgrades",
        enabled = true,
        grant = { "guildcolor" }
    },
    {
        key = "guildflag",
        label = "Guild flag",
        section = "Money and account upgrades",
        enabled = true,
        grant = { "guildflag" }
    },
    {
        key = "roboattack",
        label = "Robo Raid",
        section = "Fun",
        enabled = true,
        paidRandom = "What its birds drop is a matter of chance; every chance is shown before it is bought.",
        grant = { "event", "roboattack" }
    },
    {
        key = "roboalert",
        label = "Robo alert",
        section = "Fun",
        enabled = true,
        grant = { "perk", 1 }
    }
};
u1.LOOKS = table.freeze({
    {
        key = "aura_leaves",
        kind = "aura",
        words = "Autumn Leaves",
        tickets = 50
    },
    {
        key = "aura_petals",
        kind = "aura",
        words = "Pink Petals",
        tickets = 50
    },
    {
        key = "aura_bubbles",
        kind = "aura",
        words = "Bubbles",
        tickets = 60
    },
    {
        key = "aura_stars",
        kind = "aura",
        words = "Starlight",
        tickets = 75
    },
    {
        key = "aura_phantom",
        kind = "aura",
        words = "Phantom Lights",
        tickets = 90
    },
    {
        key = "aura_electric",
        kind = "aura",
        words = "Electric Sparks",
        tickets = 100
    },
    {
        key = "aura_golden",
        kind = "aura",
        words = "Golden Orbs",
        tickets = 120
    },
    {
        key = "aura_fire",
        kind = "aura",
        words = "Ring of Fire",
        tickets = 150
    },
    {
        key = "aura_loyal",
        kind = "aura",
        words = "Loyal Light",
        gift = "CALENDAR",
        how = "It is not for sale. Open all 30 boxes of the calendar and it is yours."
    },
    {
        key = "aura_helmets",
        kind = "aura",
        words = "Helmet Parade",
        gift = "FRIENDS",
        how = "It is not for sale. Bring 5 new friends to level 25 and it is yours."
    },
    {
        key = "energy_blue",
        kind = "energy",
        words = "Blue Energy",
        tickets = 75
    },
    {
        key = "energy_red",
        kind = "energy",
        words = "Red Energy",
        tickets = 75
    },
    {
        key = "energy_green",
        kind = "energy",
        words = "Green Energy",
        tickets = 75
    },
    {
        key = "energy_purple",
        kind = "energy",
        words = "Purple Energy",
        tickets = 90
    },
    {
        key = "energy_pink",
        kind = "energy",
        words = "Pink Energy",
        tickets = 90
    },
    {
        key = "energy_silver",
        kind = "energy",
        words = "Silver Energy",
        tickets = 120
    },
    {
        key = "emote_bow",
        kind = "emote",
        words = "Take a Bow",
        tickets = 20
    },
    {
        key = "emote_lie",
        kind = "emote",
        words = "Lie Down",
        stays = true,
        tickets = 20
    },
    {
        key = "emote_cheer",
        kind = "emote",
        words = "Cheer",
        tickets = 30
    },
    {
        key = "emote_mad",
        kind = "emote",
        words = "Boiling Mad",
        tickets = 30
    },
    {
        key = "emote_dance",
        kind = "emote",
        words = "Dance",
        stays = true,
        tickets = 45
    },
    {
        key = "emote_headstand",
        kind = "emote",
        words = "Headstand",
        stays = true,
        tickets = 45
    },
    {
        key = "emote_backflip",
        kind = "emote",
        words = "Backflip",
        tickets = 60
    }
});
u1.look = {};

for _, v in u1.LOOKS do
    u1.look[v.key] = v;

    if v.tickets then
        u1.TICKETS[v.key] = v.tickets;
        table.insert(u1.EXTRA_VAULT, {
            section = "Looks",
            enabled = true,
            key = v.key,
            label = v.words,
            grant = { "perk", 1 }
        });
    end;
end;

function u1.vaultRules(p306: any, p307: function) -- Line: 2204
    -- upvalues: u1 (copy), Formulas (copy)
    local v308 = {};

    for _, v in p306 do
        local table_clone_ret = table.clone(v);
        table_clone_ret.priceTickets = u1.TICKETS[v.key] or v.priceTickets;

        if v.key == "moreitems" then
            local v309 = { "perk", Formulas.MAX_BAG_UPGRADES };
            local MAX_BAG_UPGRADES = Formulas.MAX_BAG_UPGRADES;
            table_clone_ret.grant = v309;
            table_clone_ret.maxPerCharacter = MAX_BAG_UPGRADES;
        elseif v.key == "chickensuit" then
            table_clone_ret.paidRandom = nil;
        elseif v.key == "greenspawnball" then
            table_clone_ret.paidRandom = nil;
            table_clone_ret.description = "One ball. It calls the monsters that live where it lies, one after the other.";
        elseif v.key == "maxenergy" then
            table_clone_ret.enabled = true;
            table_clone_ret.grant = { "energy" };
        elseif v.key == "itemvendor" then
            table_clone_ret.enabled = true;
            table_clone_ret.grant = { "items", { "item vendor" } };
            table_clone_ret.section = "Fun";
            table_clone_ret.description = "Eight kinds of things and tickets for sale in the Mushroom Trading District for two weeks.";
        end;

        if v.grant and v.grant[1] == "accessory" then
            table_clone_ret.extraGameMoney = p307(v.grant[2][1]);
        end;

        table.insert(v308, table_clone_ret);
    end;

    for _, v in u1.EXTRA_VAULT do
        local table_clone_ret = table.clone(v);
        table_clone_ret.priceTickets = u1.TICKETS[v.key];
        table.insert(v308, table_clone_ret);
    end;

    return v308;
end;

return u1;
