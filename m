From: "JayRovacsek" <JayRovacsek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_jellyfin-media-player_1.12.0_=E2=86=92_jell?= =?utf-8?q?yfin-desktop_2.0.0?=
Date: Mon, 15 Dec 2025 01:21:33 +0000
Message-ID: <470865.c3652530378@nixpkgs.nixlore.dev>
In-Reply-To: <470865@nixpkgs.nixlore.dev>
References: <470865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470865#issuecomment-3652530378
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alas - for me, the above PR for `2.0` is broken on darwin with:
```
[0/1] Install the project...
-- Install configuration: "Release"
-- Installing: /nix/store/ndci9ygiw3rw4jz64f4imqm6984sz6b7-jellyfin-media-player-2.0.0/./Jellyfin Desktop.app
-- Installing: /nix/store/ndci9ygiw3rw4jz64f4imqm6984sz6b7-jellyfin-media-player-2.0.0/./Jellyfin Desktop.app/Contents
-- Installing: /nix/store/ndci9ygiw3rw4jz64f4imqm6984sz6b7-jellyfin-media-player-2.0.0/./Jellyfin Desktop.app/Contents/MacOS
-- Installing: /nix/store/ndci9ygiw3rw4jz64f4imqm6984sz6b7-jellyfin-media-player-2.0.0/./Jellyfin Desktop.app/Contents/MacOS/Jellyfin Desktop
-- Installing: /nix/store/ndci9ygiw3rw4jz64f4imqm6984sz6b7-jellyfin-media-player-2.0.0/./Jellyfin Desktop.app/Contents/Resources
-- Installing: /nix/store/ndci9ygiw3rw4jz64f4imqm6984sz6b7-jellyfin-media-player-2.0.0/./Jellyfin Desktop.app/Contents/Resources/jellyfin.icns
-- Installing: /nix/store/ndci9ygiw3rw4jz64f4imqm6984sz6b7-jellyfin-media-player-2.0.0/./Jellyfin Desktop.app/Contents/Info.plist
mv: cannot stat '/nix/store/ndci9ygiw3rw4jz64f4imqm6984sz6b7-jellyfin-media-player-2.0.0/Jellyfin Media Player.app': No such file or directory
```
