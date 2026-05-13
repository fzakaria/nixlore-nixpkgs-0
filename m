From: "notaclementine" <notaclementine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plezy: Invisible Font on Asahi-NixOS
Date: Wed, 13 May 2026 13:11:52 +0000
Message-ID: <512891.c4441343270@nixpkgs.nixlore.dev>
In-Reply-To: <512891@nixpkgs.nixlore.dev>
References: <512891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512891#issuecomment-4441343270
X-GitHub-Login: notaclementine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah it still does unfortunately, I'm not entirely sure what to do

https://github.com/user-attachments/assets/5cdf61b4-1291-41e6-b28e-521470119183

https://github.com/user-attachments/assets/349964f2-83f5-4d8b-837b-0a93b7501378

https://github.com/user-attachments/assets/1b57068e-9cc9-43e0-a6fd-4fc66c7daef0
```
[username]@[hostname] ~/[path]> plezy
libEGL warning: failed to get driver name for fd -1

libEGL warning: MESA-LOADER: failed to retrieve device information

libEGL warning: failed to get driver name for fd -1


(com.edde746.plezy:14609): Atk-CRITICAL **: 14:56:50.852: atk_socket_embed: assertion 'plug_id != NULL' failed
** Message: 14:56:50.852: MPRIS interface initialized successfully
Gdk-Message: 14:56:50.879: Unable to load  from the cursor theme
[I]  Plezy v2.0.0+86
[I]  GamepadService: Starting on linux
[I]  Platform HTTP client  ERROR: {platform: linux, client: IOClient}
[I]  Adding mediaIndex column to DownloadedMedia (v9 migration)
[I]  Adding SyncRules table (v10 migration)
[I]  Adding enabled column to SyncRules (v11 migration)
[W]  SyncRules.enabled column already exists during migration: SqliteException(1): while executing, duplicate column name: enabled, SQL logic error (code 1)
  Causing statement: ALTER TABLE "sync_rules" ADD COLUMN "enabled" INTEGER NOT NULL DEFAULT 1 CHECK ("enabled" IN (0, 1));, parameters: 
[I]  Adding downloadFilter column to SyncRules (v12 migration)
[W]  SyncRules.downloadFilter column already exists during migration: SqliteException(1): while executing, duplicate column name: download_filter, SQL logic error (code 1)
  Causing statement: ALTER TABLE "sync_rules" ADD COLUMN "download_filter" TEXT NOT NULL DEFAULT 'unwatched';, parameters: 
[I]  Adding indexes on DownloadedMedia hot-queried columns (v13 migration)
[I]  Adding Connections, Profiles, ProfileConnections, DownloadOwners + scope/profile columns (v14 migration)
[W]  SyncRules.profileId column already exists during migration: SqliteException(1): while executing, duplicate column name: profile_id, SQL logic error (code 1)
  Causing statement: ALTER TABLE "sync_rules" ADD COLUMN "profile_id" TEXT NOT NULL DEFAULT '';, parameters: 
[I]  GamepadService: Found 0 gamepad(s)
[I]  GamepadService: Listening for gamepad events
[I]  ActiveProfileBinder: minting fresh user-token via /switch for [Profile Name]
[I]  Loaded 0 episode counts from StorageService
[I]  Loaded 0 downloads, 0 metadata entries, 0 episode counts, and 0 sync rules
[I]  Starting network monitoring for all servers
[I]  ActiveProfileBinder: bound 1/1 Plex servers for [Profile Name]
[I]  LibrariesProvider: Loaded 4 libraries
[I]  Servers connected - performing startup sync
[I]  Connectivity restored - starting bidirectional watch sync
[I]  Fetched 4 on deck items from all servers
[I]  Fetched 4 on deck items from all servers
```
