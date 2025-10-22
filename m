From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams-for-linux: 2.5.10 -> 2.6.6
Date: Wed, 22 Oct 2025 15:51:29 +0000
Message-ID: <454349.c3433109163@nixpkgs.nixlore.dev>
In-Reply-To: <454349@nixpkgs.nixlore.dev>
References: <454349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454349#issuecomment-3433109163
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds and runs on linux. Using it right now. Not sure why that GHA flow can't build it properly... 

```
teams-for-linux> Running phase: buildPhase
teams-for-linux>   • electron-builder  version=26.1.0 os=6.17.3
teams-for-linux>   • artifacts will be published if draft release exists  reason=CI detected
teams-for-linux>   • loaded configuration  file=package.json ("build" field)
teams-for-linux>   • writing effective config  file=dist/builder-effective-config.yaml
teams-for-linux>   • executing @electron/rebuild  electronVersion=37.6.1 arch=x64 buildFromSource=false appDir=./
teams-for-linux>   • installing native dependencies  arch=x64
teams-for-linux>   • completed installing native dependencies
teams-for-linux>   • packaging       platform=linux arch=x64 electron=37.6.1 appOutDir=dist/linux-unpacked
teams-for-linux>   • using custom unpacked Electron distribution  electronDist=electron-dist
teams-for-linux>   • copying unpacked Electron  source=/build/source/electron-dist destination=/build/source/dist/linux-unpacked
teams-for-linux> 🔄 Generating release info for Linux publishing...
teams-for-linux> 🔄 Generating Debian changelog...
teams-for-linux> ✅ Release info ready for Linux publishing
teams-for-linux>    Release Name: 2.6.3
teams-for-linux>    Release Date: 2025-10-21
teams-for-linux> Running phase: installPhase
teams-for-linux> ~/source/build/icons ~/source
teams-for-linux> ~/source
teams-for-linux> Copying '/nix/store/vsr7kw571h3m7hqmnc7zwhsc97lxz6wy-teams-for-linux.desktop/share/applications/teams-for-linux.desktop' into '/nix/store/s30xnrn377pzgfd67rgb7jvjap1zrfgj-teams-for-linux-2.6.3/share/applications'
teams-for-linux> Running phase: fixupPhase
teams-for-linux> shrinking RPATHs of ELF executables and libraries in /nix/store/s30xnrn377pzgfd67rgb7jvjap1zrfgj-teams-for-linux-2.6.3
teams-for-linux> checking for references to /build/ in /nix/store/s30xnrn377pzgfd67rgb7jvjap1zrfgj-teams-for-linux-2.6.3...
teams-for-linux> patching script interpreter paths in /nix/store/s30xnrn377pzgfd67rgb7jvjap1zrfgj-teams-for-linux-2.6.3
teams-for-linux> Running phase: installCheckPhase
teams-for-linux> Executing versionCheckPhase
teams-for-linux> Successfully managed to find version 2.6.3 in the output of the command /nix/store/s30xnrn377pzgfd67rgb7jvjap1zrfgj-teams-for-linux-2.6.3/bin/teams-for-linux --version
teams-for-linux> [939:1022/155209.450301:ERROR:dbus/bus.cc:408] Failed to connect to the bus: Failed to connect to socket /run/dbus/system_bus_socket: No such file or directory
teams-for-linux> No config file found (user or system-wide), using default values
teams-for-linux> 2.6.3
teams-for-linux> Finished versionCheckPhase
teams-for-linux> no Makefile or custom installCheckPhase, doing nothing
```
```
./result/bin/teams-for-linux --version
No config file found (user or system-wide), using default values
2.6.3
```
