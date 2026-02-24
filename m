From: "mlncn" <mlncn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop: fails to start from master (c87bac051e49) with missing module
Date: Tue, 24 Feb 2026 19:16:46 +0000
Message-ID: <492121.c3954217212@nixpkgs.nixlore.dev>
In-Reply-To: <492121@nixpkgs.nixlore.dev>
References: <492121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492121#issuecomment-3954217212
X-GitHub-Login: mlncn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you— it really looks like the same…

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.12, NixOS, 26.05 (Yarara), 26.05pre948651.724cf38d99ba`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-25.05, nixos-hardware, nixpkgs"`
 - nixpkgs: `/nix/store/4jnnysmn3mpb7ndi3i71zlc0qj73srkc-nixos-25.05/nixos`

### Relevant Log Output

```shell
> signal-desktop
NODE_ENV production
NODE_CONFIG_DIR /nix/store/l2dn45hgyyqfwz23vwssnwqhigxvnhv6-signal-desktop-7.89.0/share/signal-desktop/app.asar/config
NODE_CONFIG {}
ALLOW_CONFIG_MUTATIONS undefined
HOSTNAME nixos
NODE_APP_INSTANCE undefined
SUPPRESS_NO_CONFIG_WARNING undefined
SIGNAL_ENABLE_HTTP undefined
userData: /home/mlncn/.config/Signal
App threw an error during load
Error: Cannot find module 'brace-expansion'
Require stack:
- /nix/store/l2dn45hgyyqfwz23vwssnwqhigxvnhv6-signal-desktop-7.89.0/share/signal-desktop/app.asar/node_modules/minimatch/minimatch.js
- /nix/store/l2dn45hgyyqfwz23vwssnwqhigxvnhv6-signal-desktop-7.89.0/share/signal-desktop/app.asar/node_modules/@electron/asar/lib/asar.js
- /nix/store/l2dn45hgyyqfwz23vwssnwqhigxvnhv6-signal-desktop-7.89.0/share/signal-desktop/app.asar/ts/updater/linux.main.js
- /nix/store/l2dn45hgyyqfwz23vwssnwqhigxvnhv6-signal-desktop-7.89.0/share/signal-desktop/app.asar/ts/updater/index.main.js
- /nix/store/l2dn45hgyyqfwz23vwssnwqhigxvnhv6-signal-desktop-7.89.0/share/signal-desktop/app.asar/app/main.main.js
    at Module._resolveFilename (node:internal/modules/cjs/loader:1390:15)
    at s._resolveFilename (node:electron/js2c/browser_init:2:136291)
    at defaultResolveImpl (node:internal/modules/cjs/loader:1032:19)
    at resolveForCJSWithHooks (node:internal/modules/cjs/loader:1037:22)
    at Module._load (node:internal/modules/cjs/loader:1199:37)
    at c._load (node:electron/js2c/node_init:2:17993)
    at TracingChannel.traceSync (node:diagnostics_channel:328:14)
    at wrapModuleLoad (node:internal/modules/cjs/loader:244:24)
    at Module.require (node:internal/modules/cjs/loader:1470:12)
    at require (node:internal/modules/helpers:147:16)
Unhandled Error: Error: Cannot find module 'brace-expansion'
Require stack:
- /nix/store/l2dn45hgyyqfwz23vwssnwqhigxvnhv6-signal-desktop-7.89.0/share/signal-desktop/app.asar/node_modules/minimatch/minimatch.js
- /nix/store/l2dn45hgyyqfwz23vwssnwqhigxvnhv6-signal-desktop-7.89.0/share/signal-desktop/app.asar/node_modules/@electron/asar/lib/asar.js
- /nix/store/l2dn45hgyyqfwz23vwssnwqhigxvnhv6-signal-desktop-7.89.0/share/signal-desktop/app.asar/ts/updater/linux.main.js
- /nix/store/l2dn45hgyyqfwz23vwssnwqhigxvnhv6-signal-desktop-7.89.0/share/signal-desktop/app.asar/ts/updater/index.main.js
- /nix/store/l2dn45hgyyqfwz23vwssnwqhigxvnhv6-signal-desktop-7.89.0/share/signal-desktop/app.asar/app/main.main.js
    at Module._resolveFilename (node:internal/modules/cjs/loader:1390:15)
    at s._resolveFilename (node:electron/js2c/browser_init:2:136291)
    at defaultResolveImpl (node:internal/modules/cjs/loader:1032:19)
    at resolveForCJSWithHooks (node:internal/modules/cjs/loader:1037:22)
    at Module._load (node:internal/modules/cjs/loader:1199:37)
    at c._load (node:electron/js2c/node_init:2:17993)
    at TracingChannel.traceSync (node:diagnostics_channel:328:14)
    at wrapModuleLoad (node:internal/modules/cjs/loader:244:24)
    at Module.require (node:internal/modules/cjs/loader:1470:12)
    at require (node:internal/modules/helpers:147:16)
Unhandled Error
Error: Cannot find module 'brace-expansion'
Require stack:
- /nix/store/l2dn45hgyyqfwz23vwssnwqhigxvnhv6-signal-desktop-7.89.0/share/signal-desktop/app.asar/node_modules/minimatch/minimatch.js
- /nix/store/l2dn45hgyyqfwz23vwssnwqhigxvnhv6-signal-desktop-7.89.0/share/signal-desktop/app.asar/node_modules/@electron/asar/lib/asar.js
- /nix/store/l2dn45hgyyqfwz23vwssnwqhigxvnhv6-signal-desktop-7.89.0/share/signal-desktop/app.asar/ts/updater/linux.main.js
- /nix/store/l2dn45hgyyqfwz23vwssnwqhigxvnhv6-signal-desktop-7.89.0/share/signal-desktop/app.asar/ts/updater/index.main.js
- /nix/store/l2dn45hgyyqfwz23vwssnwqhigxvnhv6-signal-desktop-7.89.0/share/signal-desktop/app.asar/app/main.main.js
    at Module._resolveFilename (node:internal/modules/cjs/loader:1390:15)
    at s._resolveFilename (node:electron/js2c/browser_init:2:136291)
    at defaultResolveImpl (node:internal/modules/cjs/loader:1032:19)
    at resolveForCJSWithHooks (node:internal/modules/cjs/loader:1037:22)
    at Module._load (node:internal/modules/cjs/loader:1199:37)
    at c._load (node:electron/js2c/node_init:2:17993)
    at TracingChannel.traceSync (node:diagnostics_channel:328:14)
    at wrapModuleLoad (node:internal/modules/cjs/loader:244:24)
    at Module.require (node:internal/modules/cjs/loader:1470:12)
    at require (node:internal/modules/helpers:147:16)
```
