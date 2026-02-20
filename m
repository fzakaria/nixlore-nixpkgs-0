From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart: use dart-source in linux
Date: Fri, 20 Feb 2026 22:09:11 +0000
Message-ID: <492235.c3937393362@nixpkgs.nixlore.dev>
In-Reply-To: <492235@nixpkgs.nixlore.dev>
References: <492235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492235#issuecomment-3937393362
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 492235`
Commit: `9a2382c7f43ceedfe20e3e16cb7def6a7fc0e10c`

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- discourse
- discourseAllPlugins
- voicevox

  :white_check_mark: 54 packages built:

- adw-gtk3
- ags
- bitwarden-desktop
- cosmic-settings-daemon
- dart-sass
- dart-sass.pubcache
- domine
- domine.pubcache
- feishin
- flutterPackages-source.v3_41 (flutterPackages-source.stable)
- flutterPackages-source.v3_32
- flutterPackages-source.v3_35
- flutterPackages-source.v3_38
- fvm
- fvm.pubcache
- gitbutler
- gitlab
- gitlab-ee
- homer
- hyprpanel
- jekyll
- jsonnet
- jsonnet.doc
- mealie
- mealie.dist
- melos
- melos.pubcache
- peertube
- peertube.cli
- peertube.runner
- protoc-gen-dart
- protoc-gen-dart.pubcache
- quarto
- quartoMinimal
- r2modman
- redisinsight
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- rustdesk-flutter
- rustdesk-flutter.debug
- rustdesk-flutter.pubcache
- serverpod_cli
- serverpod_cli.pubcache
- shopware-cli
- tuliprox
- unsure
- unsure.pubcache
- vaultwarden-webvault
- vikunja
- vikunja-desktop
- vscode-runner
- vscode-runner.pubcache

---

Error logs: `aarch64-linux`

voicevox
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
 WARN  Unsupported engine: wanted: {&quot;node&quot;:&quot;&gt;=22.14.0 &lt;23&quot;} (current: {&quot;node&quot;:&quot;v24.13.0&quot;,&quot;pnpm&quot;:&quot;10.28.0&quot;})

&gt; voicevox@0.25.1 electron:build:compile /build/source
&gt; cross-env VITE_TARGET=electron vite build

failed to load config from /build/source/vite.config.ts
error during build:
Error: Command failed: /nix/store/j80rf2ny4nkn0iz73gjv4dmarsf49dki-electron-38.8.1/bin/electron /build/source/build/getElectronVersion.mjs
    at genericNodeError (node:internal/errors:985:15)
    at wrappedFn (node:internal/errors:539:14)
    at checkExecSyncError (node:child_process:925:11)
    at execFileSync (node:child_process:961:15)
    at getElectronTargetVersion (file:///build/source/node_modules/.vite-temp/vite.config.ts.timestamp-1771622036343-cc9ed84bc8521.mjs:186:18)
    at file:///build/source/node_modules/.vite-temp/vite.config.ts.timestamp-1771622036343-cc9ed84bc8521.mjs:218:46
    at loadConfigFromFile (file:///build/source/node_modules/.pnpm/vite@6.3.5_@types+node@22.15.24_jiti@2.4.2_sass-embedded@1.89.2_tsx@4.20.3/node_modules/vite/dist/node/chunks/dep-DBxKXgDP.js:49224:64)
    at async resolveConfig (file:///build/source/node_modules/.pnpm/vite@6.3.5_@types+node@22.15.24_jiti@2.4.2_sass-embedded@1.89.2_tsx@4.20.3/node_modules/vite/dist/node/chunks/dep-DBxKXgDP.js:48718:24)
    at async createBuilder (file:///build/source/node_modules/.pnpm/vite@6.3.5_@types+node@22.15.24_jiti@2.4.2_sass-embedded@1.89.2_tsx@4.20.3/node_modules/vite/dist/node/chunks/dep-DBxKXgDP.js:46707:18)
    at async CAC.&lt;anonymous&gt; (file:///build/source/node_modules/.pnpm/vite@6.3.5_@types+node@22.15.24_jiti@2.4.2_sass-embedded@1.89.2_tsx@4.20.3/node_modules/vite/dist/node/cli.js:862:23)
 ELIFECYCLE  Command failed with exit code 1.</pre>
