From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] uriparser: 1.0.0 -> 1.0.1
Date: Thu, 07 May 2026 14:01:28 +0000
Message-ID: <514139.r4244628835@nixpkgs.nixlore.dev>
In-Reply-To: <514139@nixpkgs.nixlore.dev>
References: <514139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514139#pullrequestreview-4244628835
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good, build failure is unrelated to the update.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 514139`
Commit: `e74c8e621589eb86c841a4a2c87e4554ac818b13`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- winboat

  :white_check_mark: 36 packages built:

- boca
- brutespray
- budgie-control-center
- budgie-control-center.debug
- crowbar
- crowbar.dist
- freac
- freerdp
- gnome-connections
- gnome-control-center
- gnome-control-center.debug
- gnome-remote-desktop
- gtk-frdp
- guacamole-server
- kdePackages.krdc
- kdePackages.krdc.debug
- kdePackages.krdc.dev
- kdePackages.krdc.devtools
- kdePackages.krdp
- kdePackages.krdp.debug
- kdePackages.krdp.dev
- kdePackages.krdp.devtools
- librenms
- medusa
- medusa.man
- miktex
- monitoring-plugins
- nagiosPlugins.check_wmi_plus
- phosh
- phosh-mobile-settings
- remmina
- uriparser
- weston
- x11docker
- xwayland-run
- xwayland-run.man

---

Error logs: `x86_64-linux`

winboat
<pre>../../build/renderer/assets/index-BClKkE2X.js   2,454.84 kB │ gzip: 657.82 kB
✓ built in 59.15s
Renderer &amp; main successfully transpiled! (ready to be built with electron-builder)
npm warn Unknown cli config &quot;--linux&quot;. This will stop working in the next major version of npm.
npm warn Unknown env config &quot;nodedir&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
npm warn Unknown env config &quot;platform&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
npm warn Unknown env config &quot;arch&quot;. This will stop working in the next major version of npm. See `npm help npmrc` for supported config options.
  • electron-builder  version=26.0.12 os=6.12.85
  • loaded configuration  file=/build/source/electron-builder.json
  • writing effective config  file=dist/builder-effective-config.yaml
  • executing @electron/rebuild  electronVersion=41.3.0 arch=x64 buildFromSource=false appDir=./
  • installing native dependencies  arch=x64
  • preparing       moduleName=argon2 arch=x64
  ⨯ Could not detect abi for version 41.3.0 and runtime electron.  Updating &quot;node-abi&quot; might help solve this issue if it is a new release of electron  failedTask=build stackTrace=Error: Could not detecn
    at Object.getAbi (/build/source/node_modules/node-abi/index.js:39:9)
    at get ABI (/build/source/node_modules/@electron/rebuild/lib/rebuild.js:89:39)
    at PrebuildInstall.prebuiltModuleExists (/build/source/node_modules/@electron/rebuild/lib/module-type/prebuild-install.js:61:179)
    at ModuleRebuilder.prebuildInstallNativeModuleExists (/build/source/node_modules/@electron/rebuild/lib/module-rebuilder.js:70:37)
    at Rebuilder.rebuildModuleAt (/build/source/node_modules/@electron/rebuild/lib/rebuild.js:143:35)
    at async Rebuilder.rebuild (/build/source/node_modules/@electron/rebuild/lib/rebuild.js:115:17)</pre>

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
