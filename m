From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] shipwright: 9.0.2 -> 9.0.5
Date: Thu, 14 Aug 2025 15:05:24 +0000
Message-ID: <433677.r3120960645@nixpkgs.nixlore.dev>
In-Reply-To: <433677@nixpkgs.nixlore.dev>
References: <433677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433677#pullrequestreview-3120960645
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds properly for me, but crashes on launch. I'm on unstable, so I don't know if that would factor in.
```
soh
[2025-08-14 09:25:38.385] [info] [OtrArchive.cpp:73] Opened mpq file "/nix/store/cg6hifdvd3a0fmwc5m7ysyyndibin9v3-shipwright-9.0.5/lib/soh.otr"
[2025-08-14 09:25:38.402] [info] [OtrArchive.cpp:73] Opened mpq file "/home/keenan/.local/share/soh//oot.otr"
[2025-08-14 09:25:38.414] [/build/source/libultraship/src/resource/archive/ArchiveManager.cpp:217] [info] Reading archive: /home/keenan/.local/share/soh//oot.otr
[2025-08-14 09:25:38.427] [/build/source/libultraship/src/resource/archive/OtrArchive.cpp:73] [info] Opened mpq file "/home/keenan/.local/share/soh//oot.otr"
[2025-08-14 09:25:38.436] [/build/source/libultraship/src/resource/archive/ArchiveManager.cpp:247] [info] Adding Archive /home/keenan/.local/share/soh//oot.otr to Archive Manager
[2025-08-14 09:25:38.440] [/build/source/libultraship/src/resource/archive/ArchiveManager.cpp:217] [info] Reading archive: /nix/store/cg6hifdvd3a0fmwc5m7ysyyndibin9v3-shipwright-9.0.5/lib/soh.otr
[2025-08-14 09:25:38.441] [/build/source/libultraship/src/resource/archive/OtrArchive.cpp:73] [info] Opened mpq file "/nix/store/cg6hifdvd3a0fmwc5m7ysyyndibin9v3-shipwright-9.0.5/lib/soh.otr"
[2025-08-14 09:25:38.441] [/build/source/libultraship/src/resource/archive/ArchiveManager.cpp:247] [info] Adding Archive /nix/store/cg6hifdvd3a0fmwc5m7ysyyndibin9v3-shipwright-9.0.5/lib/soh.otr to Archive Manager
[2025-08-14 09:25:38.460] [/build/source/libultraship/src/graphic/Fast3D/gfx_sdl2.cpp:230] [warning] Can't detect on which monitor we are. Probably out of display area?
[2025-08-14 09:25:38.460] [/build/source/libultraship/src/graphic/Fast3D/gfx_sdl2.cpp:231] [warning] invalid displayID
[2025-08-14 09:25:38.460] [/build/source/libultraship/src/graphic/Fast3D/gfx_sdl2.cpp:240] [error] Invalid display
[2025-08-14 09:25:38.460] [/build/source/libultraship/src/graphic/Fast3D/gfx_sdl2.cpp:257] [error] Failed to switch from or to fullscreen mode.
[2025-08-14 09:25:38.460] [/build/source/libultraship/src/graphic/Fast3D/gfx_sdl2.cpp:258] [error] Invalid window
Failed to initialize OpenGL loader!
[2025-08-14 09:25:38.507] [/build/source/soh/soh/OTRGlobals.cpp:346] [info] Starting Ship of Harkinian version Blair Foxtrot (9.0.5) (Branch: fetchgit | Commit: 7d7072f)
[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN 100 Skulls Hint


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN 100 Skulls Hint


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN 50 Skulls Hint


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN 50 Skulls Hint


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN 40 Skulls Hint


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN 40 Skulls Hint


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN 30 Skulls Hint


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN 30 Skulls Hint


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN 20 Skulls Hint


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN 20 Skulls Hint


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN 10 Skulls Hint


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN 10 Skulls Hint


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Sheik in Temple of Time Hint


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Sheik in Temple of Time Hint


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Final Frogs in River Hint


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Final Frogs in River Hint


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Biggoron Claim Check Hint


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Biggoron Claim Check Hint


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Big Poe Reward Hint


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Big Poe Reward Hint


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Anju's Child Chickens Hint


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Anju's Child Chickens Hint


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN DMC Upper Grotto Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN DMC Upper Grotto Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN DMC Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN DMC Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN GC Medigoron Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN GC Medigoron Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN GC Maze Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN GC Maze Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN DMT Storms Grotto Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN DMT Storms Grotto Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN DMT Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN DMT Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Graveyard Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Graveyard Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Kak Open Grotto Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Kak Open Grotto Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN HC Storm Grotto Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN HC Storm Grotto Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN HC Rock Wall Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN HC Rock Wall Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN HC Near Malon Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN HC Near Malon Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Market Rightmost Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Market Rightmost Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Market Right Center Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Market Right Center Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Market Leftmost Center Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Market Leftmost Center Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Market Left Center Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Market Left Center Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN HF Southeast Grotto Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN HF Southeast Grotto Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN ERROR HINT


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN ERROR HINT


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN KF Left Near Deku Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN KF Left Near Deku Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN KF Right Near Deku Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN KF Right Near Deku Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN KF Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN KF Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN KF Storms Grotto Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN KF Storms Grotto Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN LW Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN LW Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN LW Near Shortcuts Grotto Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN LW Near Shortcuts Grotto Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN SFM Near LW Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN SFM Near LW Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN SFM Center Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN SFM Center Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN SFM Near Saria Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN SFM Near Saria Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN HF Cow Grotto Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN HF Cow Grotto Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN HF Near Market Grotto Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN HF Near Market Grotto Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN HF Open Grotto Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN HF Open Grotto Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN ZR Near Domain Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN ZR Near Domain Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN ZR Near Grottos Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN ZR Near Grottos Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN ZR Open Grotto Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN ZR Open Grotto Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN ZD Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN ZD Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN ZF Near Jabu Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN ZF Near Jabu Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN ZF Near Fairy Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN ZF Near Fairy Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN LH Near Lab Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN LH Near Lab Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN LH Southeast Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN LH Southeast Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN LH Southwest Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN LH Southwest Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Gerudo Valley Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Gerudo Valley Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Desert Colossus Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Desert Colossus Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Dodongo's Cavern Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Dodongo's Cavern Gossip Stone


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Ganondorf Hint


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Ganondorf Hint


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Ganondorf Joke


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Ganondorf Joke


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Sheik in Ganons Castle Hint


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Sheik in Ganons Castle Hint


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Dampe's Diary Hint


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Dampe's Diary Hint


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Treasure Chest Game Greg Hint


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Treasure Chest Game Greg Hint


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN ToT Altar as Child


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN ToT Altar as Child


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN ToT Altar as Adult


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN ToT Altar as Adult


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Saria's Magic Hint


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Saria's Magic Hint


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Loach Hint


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Loach Hint


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Fishing Pole Hint


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Fishing Pole Hint


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Minuet of Forest Destination


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Minuet of Forest Destination


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Bolero of Fire Destination


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Bolero of Fire Destination


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Serenade of Water Destination


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Serenade of Water Destination


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Requiem of Spirit Destination


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Requiem of Spirit Destination


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Nocturne of Shadow Destination


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Nocturne of Shadow Destination


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Prelude of Light Destination


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Prelude of Light Destination


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Horseback Archery Hint


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Horseback Archery Hint


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Malon Hint


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Malon Hint


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Foolish


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Foolish


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Way of the Hero


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Way of the Hero


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Adult Altar


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Adult Altar


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Child Altar


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Child Altar


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Item Area


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Item Area


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Entrance


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Entrance


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Trial


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Trial


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Item


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Item


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Area


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Area


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Message


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:226] [debug]     REPEATED STRING IN Message


[2025-08-14 09:25:38.508] [/build/source/soh/soh/Enhancements/randomizer/static_data.cpp:245] [debug]     REPEATED STRING WITH le Château d'Hyrule


[2025-08-14 09:25:38.514] [/build/source/libultraship/src/debug/Console.cpp:65] [warning] Attempting to add command set that already exists
[2025-08-14 09:25:38.514] [/build/source/libultraship/src/debug/Console.cpp:65] [warning] Attempting to add command get that already exists
[2025-08-14 09:25:38.514] [/build/source/libultraship/src/debug/Console.cpp:65] [warning] Attempting to add command help that already exists
[2025-08-14 09:25:38.514] [/build/source/libultraship/src/debug/Console.cpp:65] [warning] Attempting to add command clear that already exists
[2025-08-14 09:25:38.514] [/build/source/libultraship/src/debug/Console.cpp:65] [warning] Attempting to add command unbind that already exists
[2025-08-14 09:25:38.514] [/build/source/libultraship/src/debug/Console.cpp:65] [warning] Attempting to add command bind that already exists
[2025-08-14 09:25:38.514] [/build/source/libultraship/src/debug/Console.cpp:65] [warning] Attempting to add command bind-toggle that already exists
[2025-08-14 09:25:38.607] [/build/source/libultraship/src/public/libultra/os.cpp:21] [info] Added SDL game controllers from "/nix/store/cg6hifdvd3a0fmwc5m7ysyyndibin9v3-shipwright-9.0.5/lib/gamecontrollerdb.txt" (656)
[2025-08-14 09:25:41.772] [/build/source/libultraship/src/debug/CrashHandler.cpp:72] [critical] Signal: 11
INVALID ACCESS TO STORAGE
Registers:
RAX: 0x0000000027CE3E18
RDI: 0x0000000000000000
RSI: 0x0000000000000000
RDX: 0x0000000200000003
RCX: 0x00000000265A29F8
R8:  0x0000000000000000
R9:  0x0000000026439A20
R10: 0x000000000000000A
R11: 0x0000000000000000
RSP: 0x00007FFCF44CA480
RBX: 0x0000000000000000
RBP: 0x00000000025F9E08
R12: 0x0000000028A0D070
R13: 0x00007FFCF44CA4C0
R14: 0x0000000028A0D0A8
R15: 0x000000000269FC20
RIP: 0x0000000001C9AFCB
EFL: 0x0000000000210206
Traceback:
1 /nix/store/g8zyryr9cr6540xsyg4avqkwgxpnwj2a-glibc-2.40-66/lib/libc.so.6(+0x414b0) [0x7dd8fc4414b0]
2 ImGui_ImplOpenGL3_NewFrame() (+0x1B)
3 Ship::Gui::StartFrame() (+0x11)
4 Ship::Gui::StartDraw() (+0x9)
5 Fast::Fast3dWindow::DrawAndRunGraphicsCommands(Gfx*, std::unordered_map<MtxS*, MtxF, std::hash<MtxS*>, std::equal_to<MtxS*>, std::allocator<std::pair<MtxS* const, MtxF> > > const&) (+0x136)
6 RunCommands(Gfx*, std::vector<std::unordered_map<MtxS*, MtxF, std::hash<MtxS*>, std::equal_to<MtxS*>, std::allocator<std::pair<MtxS* const, MtxF> > >, std::allocator<std::unordered_map<MtxS*, MtxF, std::hash<MtxS*>, std::equal_to<MtxS*>, std::allocator<std::pair<MtxS* const, MtxF> > > > > const&) (+0x11E)
7 Graph_ProcessGfxCommands (+0x27B)
8 Graph_ThreadEntry (+0x199)
9 Main (+0x32E)
10 main (+0x2F)
11 /nix/store/g8zyryr9cr6540xsyg4avqkwgxpnwj2a-glibc-2.40-66/lib/libc.so.6(+0x2a47e) [0x7dd8fc42a47e]
12 __libc_start_main (+0x89)
13 _start (+0x25)
Build Information:
Game Version: Blair Foxtrot (9.0.5)
Git Branch: fetchgit
Git Commit: 7d7072f
Build Date: Jan  1 1980 00:00:00
```
## `nixpkgs-review` result for [#433677](https://github.com/NixOS/nixpkgs/pull/433677)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 433677`

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/16967895905

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- shipwright

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- shipwright

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- shipwright
