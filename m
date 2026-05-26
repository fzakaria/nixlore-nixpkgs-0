From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: don't accidentally package electron-dist into .asar file
Date: Tue, 26 May 2026 01:26:47 +0000
Message-ID: <523841.c4538822528@nixpkgs.nixlore.dev>
In-Reply-To: <523841@nixpkgs.nixlore.dev>
References: <523841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523841#issuecomment-4538822528
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523841`
Commit: [`5503b60a1bb4de4c36bb0ba400c3a1be147c7508`](https://github.com/NixOS/nixpkgs/commit/5503b60a1bb4de4c36bb0ba400c3a1be147c7508) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5503b60a1bb4de4c36bb0ba400c3a1be147c7508..pull/523841/head))
Merge: [`337cde92f95aa4e7c773a4a0b854112edd3361d0`](https://github.com/NixOS/nixpkgs/commit/337cde92f95aa4e7c773a4a0b854112edd3361d0)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/26426275543

---
### `x86_64-linux`

  :x: 1 package failed to build:

- teams-for-linux

  :white_check_mark: 7 packages built:

- caprine
- cherry-studio
- ivpn-ui
- mqtt-explorer
- opencode-desktop
- repath-studio
- shogihome

---

Error logs: `x86_64-linux`

teams-for-linux
<pre>✅ Release info ready for Linux publishing
   Release Name: 2.10.0
   Release Date: 2026-05-19
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
~/source/build/icons ~/source
~/source
Copying &#x27;/nix/store/2kz6fqksbfwd44vwn37ndqx8d8mw1k7h-teams-for-linux.desktop/share/applications/teams-for-linux.desktop&#x27; into &#x27;/nix/store/w3vjx7gdzipz3d86py7aknxivg7vfg0l-teams-for-linux-2.10.0/share/applications&#x27;
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/w3vjx7gdzipz3d86py7aknxivg7vfg0l-teams-for-linux-2.10.0
checking for references to /build/ in /nix/store/w3vjx7gdzipz3d86py7aknxivg7vfg0l-teams-for-linux-2.10.0...
patching script interpreter paths in /nix/store/w3vjx7gdzipz3d86py7aknxivg7vfg0l-teams-for-linux-2.10.0
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 2.10.0 in the output of the command /nix/store/w3vjx7gdzipz3d86py7aknxivg7vfg0l-teams-for-linux-2.10.0/bin/teams-for-linux --version
[1122:0526/010300.753828:FATAL:sandbox/linux/suid/client/setuid_sandbox_host.cc:166] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I&#x27;m aborting now. You need to make sure that {{storeDir}}/libexec/electron/chrome-sandbox is owned by root and has mode 4755.
Did not find version 2.10.0 in the output of the command /nix/store/w3vjx7gdzipz3d86py7aknxivg7vfg0l-teams-for-linux-2.10.0/bin/teams-for-linux --help
[1130:0526/010302.316798:FATAL:sandbox/linux/suid/client/setuid_sandbox_host.cc:166] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I&#x27;m aborting now. You need to make sure that {{storeDir}}/libexec/electron/chrome-sandbox is owned by root and has mode 4755.</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- teams-for-linux

  :white_check_mark: 6 packages built:

- caprine
- cherry-studio
- mqtt-explorer
- opencode-desktop
- repath-studio
- shogihome

---

Error logs: `aarch64-linux`

teams-for-linux
<pre>   Release Date: 2026-05-19
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
~/source/build/icons ~/source
~/source
Copying &#x27;/nix/store/v0dqyaszlypwhwc26lwijm6nzwk1cxhq-teams-for-linux.desktop/share/applications/teams-for-linux.desktop&#x27; into &#x27;/nix/store/x5g7vr1wkm898nal94dk0nqq6zf33945-teams-for-linux-2.10.0/share/applications&#x27;
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/x5g7vr1wkm898nal94dk0nqq6zf33945-teams-for-linux-2.10.0
checking for references to /build/ in /nix/store/x5g7vr1wkm898nal94dk0nqq6zf33945-teams-for-linux-2.10.0...
patching script interpreter paths in /nix/store/x5g7vr1wkm898nal94dk0nqq6zf33945-teams-for-linux-2.10.0
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 2.10.0 in the output of the command /nix/store/x5g7vr1wkm898nal94dk0nqq6zf33945-teams-for-linux-2.10.0/bin/teams-for-linux --version
[1122:0526/010131.929132:FATAL:sandbox/linux/suid/client/setuid_sandbox_host.cc:166] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I&#x27;m aborting now. You need to make sure that {{storeDir}}/libexec/electron/chrome-sandbox is owned by root and has mode 4755.
[1127:0526/010132.008682:ERROR:content/app/content_main_runner_impl.cc:418] Failed to initialize cpuinfo
Did not find version 2.10.0 in the output of the command /nix/store/x5g7vr1wkm898nal94dk0nqq6zf33945-teams-for-linux-2.10.0/bin/teams-for-linux --help
[1130:0526/010134.374258:FATAL:sandbox/linux/suid/client/setuid_sandbox_host.cc:166] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I&#x27;m aborting now. You need to make sure that {{storeDir}}/libexec/electron/chrome-sandbox is owned by root and has mode 4755.
[1135:0526/010134.434403:ERROR:content/app/content_main_runner_impl.cc:418] Failed to initialize cpuinfo</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- caprine
- cherry-studio

  :white_check_mark: 2 packages built:

- mqtt-explorer
- shogihome

---

Error logs: `x86_64-darwin`

caprine
<pre>&gt; tsc

npm warn Unknown env config &quot;nodedir&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
npm warn Unknown env config &quot;platform&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
npm warn Unknown env config &quot;arch&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
  • electron-builder  version=24.12.0 os=24.6.0
  • loaded configuration  file=package.json (&quot;build&quot; field)
  • writing effective config  file=dist/builder-effective-config.yaml
  • packaging       platform=darwin arch=x64 electron=41.6.1 appOutDir=dist/mac
  • copying Electron  source=/nix/build/nix-75941-1376745384/tmp.8ICSBfFmWX/Electron.app destination=/nix/build/nix-75941-1376745384/source/dist/mac/Electron.app
  ⨯ corrupted Electron dist  failedTask=build stackTrace=Error: corrupted Electron dist
    at createMacApp (/nix/build/nix-75941-1376745384/source/node_modules/app-builder-lib/src/electron/electronMac.ts:93:11)
    at beforeCopyExtraFiles (/nix/build/nix-75941-1376745384/source/node_modules/app-builder-lib/src/electron/ElectronFramework.ts:82:5)
    at MacPackager.doPack (/nix/build/nix-75941-1376745384/source/node_modules/app-builder-lib/src/platformPackager.ts:288:7)
    at MacPackager.pack (/nix/build/nix-75941-1376745384/source/node_modules/app-builder-lib/src/macPackager.ts:192:9)
    at Packager.doBuild (/nix/build/nix-75941-1376745384/source/node_modules/app-builder-lib/src/packager.ts:442:9)
    at executeFinally (/nix/build/nix-75941-1376745384/source/node_modules/builder-util/src/promise.ts:12:14)
    at Packager._build (/nix/build/nix-75941-1376745384/source/node_modules/app-builder-lib/src/packager.ts:376:31)
    at Packager.build (/nix/build/nix-75941-1376745384/source/node_modules/app-builder-lib/src/packager.ts:337:12)
    at executeFinally (/nix/build/nix-75941-1376745384/source/node_modules/builder-util/src/promise.ts:12:14)</pre>

cherry-studio
<pre>Downloading rtk binary for darwin-x64...
Downloading rtk binary for darwin-x64...
Downloading: https://github.com/rtk-ai/rtk/releases/download/v0.30.1/rtk-x86_64-apple-darwin.tar.gz
Failed to download binaries: spawnSync curl ENOENT
Skipping install: target (darwin/x64) matches current system
  • detected workspace root for project using packageManager field  pm=pnpm config=pnpm@10.27.0 resolved=/nix/build/nix-75941-1376745390/source projectDir=/nix/build/nix-75941-1376745390/source
  • executing @electron/rebuild  electronVersion=40.10.0 arch=x64 buildFromSource=false workspaceRoot=/nix/build/nix-75941-1376745390/source projectDir=./ appDir=./
  • installing native dependencies  arch=x64
  • preparing       moduleName=@paymoapp/electron-shutdown-handler arch=x64
  ⨯ gyp: No Xcode or CLT version detected!
Error: `gyp` failed with exit code: 1
    at ChildProcess.&lt;anonymous&gt; (/nix/build/nix-75941-1376745390/source/node_modules/.pnpm/node-gyp@11.5.0/node_modules/node-gyp/lib/configure.js:317:18)
    at ChildProcess.emit (node:events:509:28)
    at ChildProcess._handle.onexit (node:internal/child_process:295:12)

  ⨯ node-gyp failed to rebuild &#x27;/nix/build/nix-75941-1376745390/source/node_modules/.pnpm/@paymoapp+electron-shutdown-handler@1.1.2/node_modules/@paymoapp/electron-shutdown-handler&#x27;  failedTask=build stackTrace=Error: node-gyp failed to rebuild &#x27;/nix/build/nix-75941-1376745390/source/node_modules/.pnpm/@paymoapp+electron-shutdown-handler@1.1.2/node_modules/@paymoapp/electron-shutdown-handler&#x27;
    at ChildProcess.&lt;anonymous&gt; (file:///nix/build/nix-75941-1376745390/source/node_modules/.pnpm/@electron+rebuild@4.0.3/node_modules/@electron/rebuild/lib/module-type/node-gyp/node-gyp.js:114:24)
    at ChildProcess.emit (node:events:509:28)
    at ChildProcess._handle.onexit (node:internal/child_process:295:12)</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- caprine

  :white_check_mark: 4 packages built:

- cherry-studio
- mqtt-explorer
- opencode-desktop
- shogihome

---

Error logs: `aarch64-darwin`

caprine
<pre>&gt; tsc

npm warn Unknown env config &quot;nodedir&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
npm warn Unknown env config &quot;platform&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
npm warn Unknown env config &quot;arch&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
  • electron-builder  version=24.12.0 os=24.6.0
  • loaded configuration  file=package.json (&quot;build&quot; field)
  • writing effective config  file=dist/builder-effective-config.yaml
  • packaging       platform=darwin arch=arm64 electron=41.6.1 appOutDir=dist/mac-arm64
  • copying Electron  source=/nix/build/nix-4654-3234879392/tmp.DXjnBx1tFf/Electron.app destination=/nix/build/nix-4654-3234879392/source/dist/mac-arm64/Electron.app
  ⨯ corrupted Electron dist  failedTask=build stackTrace=Error: corrupted Electron dist
    at createMacApp (/nix/build/nix-4654-3234879392/source/node_modules/app-builder-lib/src/electron/electronMac.ts:93:11)
    at beforeCopyExtraFiles (/nix/build/nix-4654-3234879392/source/node_modules/app-builder-lib/src/electron/ElectronFramework.ts:82:5)
    at MacPackager.doPack (/nix/build/nix-4654-3234879392/source/node_modules/app-builder-lib/src/platformPackager.ts:288:7)
    at MacPackager.pack (/nix/build/nix-4654-3234879392/source/node_modules/app-builder-lib/src/macPackager.ts:192:9)
    at Packager.doBuild (/nix/build/nix-4654-3234879392/source/node_modules/app-builder-lib/src/packager.ts:442:9)
    at executeFinally (/nix/build/nix-4654-3234879392/source/node_modules/builder-util/src/promise.ts:12:14)
    at Packager._build (/nix/build/nix-4654-3234879392/source/node_modules/app-builder-lib/src/packager.ts:376:31)
    at Packager.build (/nix/build/nix-4654-3234879392/source/node_modules/app-builder-lib/src/packager.ts:337:12)
    at executeFinally (/nix/build/nix-4654-3234879392/source/node_modules/builder-util/src/promise.ts:12:14)</pre>
