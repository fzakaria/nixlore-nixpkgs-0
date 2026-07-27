From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] electron{,-bin,-chromedriver}: 41 -> 43
Date: Mon, 27 Jul 2026 10:09:51 +0000
Message-ID: <545971.c5090031616@nixpkgs.nixlore.dev>
In-Reply-To: <545971@nixpkgs.nixlore.dev>
References: <545971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545971#issuecomment-5090031616
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 545971`
Commit: `c3727a95e0f9773862c6143676a128d99f2d2526`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- ddm
- fastmail-desktop
- gitify
- musicfree-desktop
- session-desktop
- silverfort-client
- solidtime-desktop
- voicevox

  :white_check_mark: 98 packages built:

- affine
- affine-bin
- antares
- antimatter-dimensions
- anytype
- aonsoku
- awakened-poe-trade
- bilibili
- bitfocus-companion
- bitwarden-directory-connector
- blockbench
- bruno
- bs-manager
- camunda-modeler
- caprine
- chatd
- cheating-daddy
- deezer-desktop
- dopamine
- drawio
- drawio-headless
- electron-fiddle
- expresslrs-configurator
- fcast-receiver
- figma-linux
- filen-desktop
- flaci
- folia-major
- folo
- freetube
- gdlauncher-carbon
- github-desktop
- goofcord
- google-chat-linux
- graphest
- gridtracker2
- headlamp
- headset
- heroic
- heroic-unwrapped
- inav-configurator
- isabelle
- isabelle-components.isabelle-linter
- itch
- ivette
- ivpn-ui
- joplin-desktop
- kando
- kopia-ui
- kuro
- legcord
- marktext
- morgen
- mqtt-explorer
- nix-tour
- obsidian
- openfortivpn-webview
- pandoc-drawio-filter
- pritunl-client
- proton-pass
- protonmail-desktop
- pvzge
- python313Packages.mkdocs-drawio-exporter
- python314Packages.mkdocs-drawio-exporter
- r2modman
- repath-studio
- revolt-desktop
- ride
- sharedown
- sieve-editor-gui
- siyuan
- slacky
- slimevr
- sparkle
- standardnotes
- stretchly
- sylk
- terra-station
- tetrio-desktop
- thorium-reader
- threema-desktop
- tlaps
- twinejs
- uhk-agent
- uhk-udev-rules
- uivonim
- unofficial-homestuck-collection
- vacuum-tube
- vikunja-desktop
- webeep-sync
- webtorrent_desktop
- whatsapp-electron
- wire-desktop
- yandex-music
- ytdownloader
- ytmdesktop
- z-library-desktop
- zepp-simulator

---

Error logs: `x86_64-linux`

gitify
<pre>  {
    &quot;name&quot;: &quot;gitify&quot;,
    &quot;version&quot;: &quot;6.20.0&quot;,
    &quot;path&quot;: &quot;/build/source&quot;,
                                       sampleEnd=      }
    }
  }
]

  ⨯ No JSON content found in output  failedTask=build stackTrace=Error: No JSON content found in output
    at PnpmNodeModulesCollector.extractJsonFromPollutedOutput (/build/source/node_modules/.pnpm/app-builder-lib@26.8.1_dmg-builder@26.8.1_electron-builder-squirrel-windows@26.8.1/node_modules/app-builder-lib/src/node-module-collector/nodeModulesCollector.ts:177:11)
    at PnpmNodeModulesCollector.parseDependenciesTree (/build/source/node_modules/.pnpm/app-builder-lib@26.8.1_dmg-builder@26.8.1_electron-builder-squirrel-windows@26.8.1/node_modules/app-builder-lib/src/node-module-collector/pnpmNodeModulesCollector.ts:77:51)
    at retries (/build/source/node_modules/.pnpm/app-builder-lib@26.8.1_dmg-builder@26.8.1_electron-builder-squirrel-windows@26.8.1/node_modules/app-builder-lib/src/node-module-collector/nodeModulesCollector.ts:100:51)
    at retry (/build/source/node_modules/.pnpm/builder-util-runtime@9.5.1/node_modules/builder-util-runtime/src/retry.ts:9:12)
    at retry (/build/source/node_modules/.pnpm/builder-util-runtime@9.5.1/node_modules/builder-util-runtime/src/retry.ts:13:14)
    at PnpmNodeModulesCollector.getNodeModules (/build/source/node_modules/.pnpm/app-builder-lib@26.8.1_dmg-builder@26.8.1_electron-builder-squirrel-windows@26.8.1/node_modules/app-builder-lib/src/node-module-collector/nodeModulesCollector.ts:54:31)
    at collectNodeModulesWithLogging (/build/source/node_modules/.pnpm/app-builder-lib@26.8.1_dmg-builder@26.8.1_electron-builder-squirrel-windows@26.8.1/node_modules/app-builder-lib/src/util/appFileCopier.ts:225:14)
    at computeNodeModuleFileSets (/build/source/node_modules/.pnpm/app-builder-lib@26.8.1_dmg-builder@26.8.1_electron-builder-squirrel-windows@26.8.1/node_modules/app-builder-lib/src/util/appFileCopier.ts:182:16)
    at /build/source/node_modules/.pnpm/app-builder-lib@26.8.1_dmg-builder@26.8.1_electron-builder-squirrel-windows@26.8.1/node_modules/app-builder-lib/src/platformPackager.ts:493:34
    at async Promise.all (index 0)</pre>

musicfree-desktop
<pre>[FAILED] Could not detect abi for version 43.1.0 and runtime electron.  Updating &quot;node-abi&quot; might help solve this issue if it is a new release of electron

An unhandled rejection has occurred inside Forge:
Error: Could not detect abi for version 43.1.0 and runtime electron.  Updating &quot;node-abi&quot; might help solve this issue if it is a new release of electron
at Object.getAbi (/build/source/node_modules/node-abi/index.js:39:9)
    at get ABI (/build/source/node_modules/@electron/rebuild/lib/rebuild.js:89:39)
    at PrebuildInstall.prebuiltModuleExists (/build/source/node_modules/@electron/rebuild/lib/module-type/prebuild-install.js:59:179)
    at ModuleRebuilder.prebuildInstallNativeModuleExists (/build/source/node_modules/@electron/rebuild/lib/module-rebuilder.js:70:37)
    at Rebuilder.rebuildModuleAt (/build/source/node_modules/@electron/rebuild/lib/rebuild.js:143:35)
    at async Rebuilder.rebuild (/build/source/node_modules/@electron/rebuild/lib/rebuild.js:115:17)
  electron-forge:plugin:webpack handling process exit with: { cleanup: true } +548ms

ERROR: `npm run package [...]` failed

Here are a few things you can try, depending on the error:
1. Make sure your build script (package) exists
  If there is none, set `dontNpmBuild = true`.
2. If the error being thrown is something similar to &quot;error:0308010C:digital envelope routines::unsupported&quot;, add `NODE_OPTIONS = &quot;--openssl-legacy-provider&quot;` to your derivation
  See https://github.com/webpack/webpack/issues/14532 for more information.
</pre>

session-desktop
<pre>Progress: resolved 1254, reused 0, downloaded 0, added 0
Progress: resolved 1254, reused 1158, downloaded 0, added 0
Progress: resolved 1254, reused 1250, downloaded 0, added 0
Progress: resolved 1254, reused 1251, downloaded 0, added 0
Progress: resolved 1254, reused 1253, downloaded 0, added 0
 ERR_PNPM_MISSING_TARBALL_INTEGRITY  Cannot install package &quot;@emoji-mart/data@https://github.com/session-foundation/session-emoji-mart/releases/download/v5.6.0/emoji-mart-data-v1.2.1.tgz&quot;: its lockfile entry has no &quot;integrity&quot; field, so pnpm cannot verify the downloaded tarball.

The lockfile may be corrupted or have been tampered with. Restore it from a trusted source, or delete it and re-run installation without --frozen-lockfile to regenerate.
Progress: resolved 1254, reused 1253, downloaded 0, added 0

ERROR: pnpm failed to install dependencies

If you see ERR_PNPM_NO_OFFLINE_TARBALL above this, follow these to fix the issue:
1. Set pnpmDeps.hash to &quot;&quot; (empty string)
2. Build the derivation and wait for it to fail with a hash mismatch
3. Copy the &#x27;got: sha256-&#x27; value back into the pnpmDeps.hash field

If you see ERR_PNPM_LOCKFILE_CONFIG_MISMATCH above this, try changing the pnpm version
Found &#x27;pnpm&#x27; with version &#x27;10.34.5&#x27;
</pre>

solidtime-desktop
<pre>npm error make: *** [uwrap.target.mk:128: Release/obj.target/uwrap/src/uwrap.o] Error 1
npm error gyp ERR! build error
npm error gyp ERR! stack Error: `make` failed with exit code: 2
npm error gyp ERR! stack at ChildProcess.&lt;anonymous&gt; (/nix/store/6crizgqnh1vmm7ax82y4as6p5f3pcp13-nodejs-slim-24.18.0-npm/lib/node_modules/npm/node_modules/node-gyp/lib/build.js:219:23)
npm error gyp ERR! System Linux 6.18.38
npm error gyp ERR! command &quot;/nix/store/p8hbhn8hdqz5p3a7y6dvi1y1x8nriybl-nodejs-slim-24.18.0/bin/node&quot; &quot;/nix/store/6crizgqnh1vmm7ax82y4as6p5f3pcp13-nodejs-slim-24.18.0-npm/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js&quot; &quot;rebuild&quot;
npm error gyp ERR! cwd /build/source/node_modules/usocket
npm error gyp ERR! node -v v24.18.0
npm error gyp ERR! node-gyp -v v12.3.0
npm error gyp ERR! $npm_package_name usocket
npm error gyp ERR! $npm_package_version 0.3.0
npm error gyp ERR! not ok
npm verbose cwd /build/source
npm verbose os Linux 6.18.38
npm verbose node v24.18.0
npm verbose npm  v11.16.0
npm verbose exit 1
npm verbose code 1
npm error Log files were not written due to an error writing to the directory: /nix/store/l7m77kn1abnrahn3pgj6rvpz41cgxizn-solidtime-desktop-0.2.7-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>
