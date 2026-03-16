From: "corngood-bot" <corngood-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnetCorePackages.fetchNupkg: use patchcil in avalonia.x11 override and add more libs
Date: Mon, 16 Mar 2026 22:13:22 +0000
Message-ID: <500511.c4070963257@nixpkgs.nixlore.dev>
In-Reply-To: <500511@nixpkgs.nixlore.dev>
References: <500511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500511#issuecomment-4070963257
X-GitHub-Login: corngood-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 500511`
Commit: [`fe1475054aac539eeb12a1891ab5f250ec51c11f`](https://github.com/NixOS/nixpkgs/commit/fe1475054aac539eeb12a1891ab5f250ec51c11f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fe1475054aac539eeb12a1891ab5f250ec51c11f..pull/500511/head))
Merge: [`0e6f14d0e83c6273771bec2e968e6baa1499b0aa`](https://github.com/NixOS/nixpkgs/commit/0e6f14d0e83c6273771bec2e968e6baa1499b0aa)

Logs: https://github.com/corngood/nixpkgs-review-gha/actions/runs/23167740250

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- nexusmods-app
- nexusmods-app-unfree

  :x: 1 package failed to build:

- scarab

  :white_check_mark: 27 packages built:

- alttpr-opentracker
- autoPatchcilHook (dotnetCorePackages.autoPatchcilHook)
- avalonia-ilspy
- blendfarm
- crossmacro
- discordchatexporter-desktop
- downkyicore
- duplicati
- galaxy-buds-client
- git-credential-manager
- hedgemodmanager
- knossosnet
- libation
- lumafly
- mesen
- mqttmultimeter
- msbuild-structured-log-viewer
- openutau
- pixieditor
- ps3-disc-dumper
- retrospy
- ryubing
- skeditor
- sourcegit
- space-station-14-launcher
- tkmm
- v2rayn

---

Error logs: `x86_64-linux`

scarab
<pre>   at System.IO.Directory.CreateDirectory(String path)
   at System.Environment.GetFolderPathCore(SpecialFolder folder, SpecialFolderOption option)
   at System.Environment.GetFolderPath(SpecialFolder folder, SpecialFolderOption option)
   at Scarab.Settings.get_ConfigPath() in /build/source/Scarab/Settings.cs:line 78
   at Scarab.Settings.GetOrCreateDirPath() in /build/source/Scarab/Settings.cs:line 96
   at Scarab.Program.SetupLogging() in /build/source/Scarab/Program.cs:line 62
   at Scarab.Program.Main(String[] args) in /build/source/Scarab/Program.cs:line 21
Did not find version 2.7.0.0 in the output of the command /nix/store/mkg9cplcv492ww7h7pv553i6fhpnbahg-scarab-2.7.0.0/bin/Scarab --help
Unhandled exception. System.UnauthorizedAccessException: Access to the path &#x27;/&quot;&#x27; is denied.
 ---&gt; System.IO.IOException: Permission denied
   --- End of inner exception stack trace ---
   at System.IO.FileSystem.CreateParentsAndDirectory(String fullPath, UnixFileMode unixCreateMode)
   at System.IO.FileSystem.CreateDirectory(String fullPath, UnixFileMode unixCreateMode)
   at System.IO.Directory.CreateDirectory(String path)
   at System.Environment.GetFolderPathCore(SpecialFolder folder, SpecialFolderOption option)
   at System.Environment.GetFolderPath(SpecialFolder folder, SpecialFolderOption option)
   at Scarab.Settings.get_ConfigPath() in /build/source/Scarab/Settings.cs:line 78
   at Scarab.Settings.GetOrCreateDirPath() in /build/source/Scarab/Settings.cs:line 96
   at Scarab.Program.SetupLogging() in /build/source/Scarab/Program.cs:line 62
   at Scarab.Program.Main(String[] args) in /build/source/Scarab/Program.cs:line 21</pre>

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- nexusmods-app
- nexusmods-app-unfree

  :x: 2 packages failed to build:

- blendfarm
- scarab

  :white_check_mark: 22 packages built:

- autoPatchcilHook (dotnetCorePackages.autoPatchcilHook)
- avalonia-ilspy
- crossmacro
- downkyicore
- duplicati
- galaxy-buds-client
- git-credential-manager
- hedgemodmanager
- knossosnet
- libation
- lumafly
- mesen
- mqttmultimeter
- msbuild-structured-log-viewer
- openutau
- pixieditor
- retrospy
- ryubing
- skeditor
- sourcegit
- tkmm
- v2rayn

---

Error logs: `aarch64-linux`

scarab
<pre>   at System.IO.Directory.CreateDirectory(String path)
   at System.Environment.GetFolderPathCore(SpecialFolder folder, SpecialFolderOption option)
   at System.Environment.GetFolderPath(SpecialFolder folder, SpecialFolderOption option)
   at Scarab.Settings.get_ConfigPath() in /build/source/Scarab/Settings.cs:line 78
   at Scarab.Settings.GetOrCreateDirPath() in /build/source/Scarab/Settings.cs:line 96
   at Scarab.Program.SetupLogging() in /build/source/Scarab/Program.cs:line 62
   at Scarab.Program.Main(String[] args) in /build/source/Scarab/Program.cs:line 21
Did not find version 2.7.0.0 in the output of the command /nix/store/gqj6by9c8qcirbhp5hlsnsyypiwglp4y-scarab-2.7.0.0/bin/Scarab --help
Unhandled exception. System.UnauthorizedAccessException: Access to the path &#x27;/&quot;&#x27; is denied.
 ---&gt; System.IO.IOException: Permission denied
   --- End of inner exception stack trace ---
   at System.IO.FileSystem.CreateParentsAndDirectory(String fullPath, UnixFileMode unixCreateMode)
   at System.IO.FileSystem.CreateDirectory(String fullPath, UnixFileMode unixCreateMode)
   at System.IO.Directory.CreateDirectory(String path)
   at System.Environment.GetFolderPathCore(SpecialFolder folder, SpecialFolderOption option)
   at System.Environment.GetFolderPath(SpecialFolder folder, SpecialFolderOption option)
   at Scarab.Settings.get_ConfigPath() in /build/source/Scarab/Settings.cs:line 78
   at Scarab.Settings.GetOrCreateDirPath() in /build/source/Scarab/Settings.cs:line 96
   at Scarab.Program.SetupLogging() in /build/source/Scarab/Program.cs:line 62
   at Scarab.Program.Main(String[] args) in /build/source/Scarab/Program.cs:line 21</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- autoPatchcilHook (dotnetCorePackages.autoPatchcilHook)

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- autoPatchcilHook (dotnetCorePackages.autoPatchcilHook)
