From: "juliadin" <juliadin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: signal-desktop: fails to start from master (c87bac051e49) with missing module
Date: Thu, 19 Feb 2026 14:43:50 +0000
Message-ID: <492121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492121
X-GitHub-Login: juliadin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When building from current master (rev c87bac051e49) signal-desktop fails to start with an mising module error.

THanks for liiking into this.

### Steps to reproduce

* Build current signal-desktop
* start from terminal
* crashes before showing any GUI elements

### Expected behaviour

The app should start normally

### Screenshots

_No response_

### Relevant log output

```console
❯ signal-desktop
NODE_ENV production
NODE_CONFIG_DIR /nix/store/l2dn45hgyyqfwz23vwssnwqhigxvnhv6-signal-desktop-7.89.0/share/signal-desktop/app.asar/config
NODE_CONFIG {}
ALLOW_CONFIG_MUTATIONS undefined
HOSTNAME transporta
NODE_APP_INSTANCE undefined
SUPPRESS_NO_CONFIG_WARNING undefined
SIGNAL_ENABLE_HTTP undefined
userData: /home/julia/.config/Signal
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

### Additional context

I tried removing my existing config dir to see if my profile was causing an issue. Didn't change anything

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.2, NixOS, 26.05 (Yarara), 26.05.git.c87bac051e49`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/julia/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/julia/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/julia/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/julia/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/julia/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/qjr1fm8hzppvjmmhk4slxxpa9iv3djfd-lix-2.94.0/share`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@eclairevoyant @marcin-serwin @teutat3s

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/492121
