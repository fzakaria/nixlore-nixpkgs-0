From: "b1tflyyyy" <b1tflyyyy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: discord: crashes when opening
Date: Fri, 04 Dec 2026 15:43:52 +0000
Message-ID: <597546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597546
X-GitHub-Login: b1tflyyyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

Discord crashes when opening.

### Steps to reproduce

Just start a discord.

### Minimal reproducer
```nix

```
### Expected behaviour

It should work normally.

### Screenshots

_No response_

### Relevant log output
```console
~ ❯ discord
[Nix] Disabling updates already done
Discord 1.0.171
App ready
(node:10503) [DEP0040] DeprecationWarning: The `punycode` module is deprecated. Please use a userland alternative instead.
(Use `Discord --trace-deprecation ...` to show where the warning was created)
Starting app.
Starting updater.
splashScreen.initSplash(false)
splashScreen.launchMainWindow: false
fatal: Error: Cannot find module 'discord_desktop_core'
Require stack:
- /nix/store/zmhq2vjwj7y2y9z475ihrrdzbfz3f6r6-discord-unwrapped-1.0.171/opt/Discord/resources/app.asar/bundle.js
Error: Cannot find module 'discord_desktop_core'
Require stack:
- /nix/store/zmhq2vjwj7y2y9z475ihrrdzbfz3f6r6-discord-unwrapped-1.0.171/opt/Discord/resources/app.asar/bundle.js
    at node:internal/modules/cjs/loader:1571:15
    at Module._resolveFilename (node:electron/js2c/browser_init:1:143908)
    at wrapResolveFilename (node:internal/modules/cjs/loader:1125:27)
    at defaultResolveImplForCJSLoading (node:internal/modules/cjs/loader:1149:10)
    at resolveForCJSWithHooks (node:internal/modules/cjs/loader:1176:12)
    at Module._load (node:internal/modules/cjs/loader:1348:5)
    at wrapModuleLoad (node:internal/modules/cjs/loader:268:19)
    at Module.require (node:internal/modules/cjs/loader:1681:12)
    at EventEmitter.<anonymous> (/nix/store/zmhq2vjwj7y2y9z475ihrrdzbfz3f6r6-discord-unwrapped-1.0.171/opt/Discord/resources/app.asar/bundle.js:10:14604)
    at EventEmitter.wrapper (node:events:639:12)
blackbox: 12/4/2026, 4:38:33 PM GMT+1 0 

----------------------------------------------
blackbox: 12/4/2026, 4:38:33 PM GMT+1 1 Sentry report: {"contexts":{"trace":{"trace_id":"93fb884555134c78932ab673169175de","span_id":"a40f2fec9f2030a7"},"app":{"app_start_time":"2026-12-04T15:38:32.877Z","app_memory":206974976,"free_memory":10990780416,"app_name":"discord","app_version":"1.0.171","app_arch":"x64"},"browser":{"name":"Chrome"},"chrome":{"name":"Chrome","type":"runtime","version":"152.0.7977.169"},"device":{"boot_time":"2026-12-04T13:51:13.861Z","arch":"x64","memory_size":16145924096,"free_memory":10990780416,"processor_count":16,"cpu_description":"AMD Ryzen 7 4800H with Radeon Graphics","processor_frequency":1113,"family":"Desktop","screen_density":1,"screen_resolution":"1920x1080"},"node":{"name":"Node","type":"runtime","version":"24.22.3"},"runtime":{"name":"Electron","version":"44.11.4"},"gpu_1":{"name":"GPU","active":true,"id":"0x1636","vendor_id":"0x1002","type":"gpu"},"gpu_2":{"name":"GPU","active":false,"id":"0x25a2","vendor_id":"0x10de","type":"gpu"},"os":{"kernel_version":"7.3.7","name":"Linux"},"culture":{"locale":"en-US","timezone":"Europe/Bratislava"},"cloud_resource":{}},"environment":"stable","release":"discord-desktop-dcbb79e1f531effaec169ad1d77c64e93126ac26","tags":{"event.origin":"electron","event.environment":"javascript","event.process":"browser"},"exception":{"values":[{"type":"Error","value":"Cannot find module 'discord_desktop_core'\nRequire stack:\n- /nix/store/zmhq2vjwj7y2y9z475ihrrdzbfz3f6r6-discord-unwrapped-1.0.171/opt/Discord/resources/app.asar/bundle.js","stacktrace":{"frames":[{"filename":"node:events","module":"node:events","function":"EventEmitter.wrapper","lineno":639,"colno":12,"in_app":false},{"filename":"app:///bundle.js","module":"bundle","function":"EventEmitter.?","lineno":10,"colno":14604,"in_app":true},{"filename":"node:internal/modules/cjs/loader","module":"loader","function":"Module.require","lineno":1681,"colno":12,"in_app":false},{"filename":"node:internal/modules/cjs/loader","module":"loader","function":"wrapModuleLoad","lineno":268,"colno":19,"in_app":false},{"filename":"node:internal/modules/cjs/loader","module":"loader","function":"Module._load","lineno":1348,"colno":5,"in_app":false},{"filename":"node:internal/modules/cjs/loader","module":"loader","function":"resolveForCJSWithHooks","lineno":1176,"colno":12,"in_app":false},{"filename":"node:internal/modules/cjs/loader","module":"loader","function":"defaultResolveImplForCJSLoading","lineno":1149,"colno":10,"in_app":false},{"filename":"node:internal/modules/cjs/loader","module":"loader","function":"wrapResolveFilename","lineno":1125,"colno":27,"in_app":false},{"filename":"node:electron/js2c/browser_init","module":"browser_init","function":"Module._resolveFilename","lineno":1,"colno":143908,"in_app":false},{"filename":"node:internal/modules/cjs/loader","module":"loader","function":"?","lineno":1571,"colno":15,"in_app":false}]},"mechanism":{"type":"generic","handled":true}}]},"event_id":"e38b4fa1c392419daf7e05b26c5ed48b","level":"error","platform":"node","timestamp":1796398713.213,"dist":"stable-linux-x64","sdk":{"integrations":["SentryMinidump","ElectronBreadcrumbs","ElectronNet","ElectronContext","ChildProcess","OnUncaughtException","PreloadInjection","AdditionalContext","Screenshots","GpuContext","RendererEventLoopBlock","EventFilters","FunctionToString","LinkedErrors","Console","NodeFetch","OnUnhandledRejection","ContextLines","LocalVariablesAsync","Context","NormalizePaths"]},"breadcrumbs":[{"timestamp":1796398713.026,"category":"console","data":{"arguments":["Discord 1.0.171"],"logger":"console"},"level":"log","message":"Discord 1.0.171"},{"timestamp":1796398713.157,"category":"electron","message":"app.will-finish-launching","type":"ui"},{"timestamp":1796398713.159,"category":"electron","message":"app.ready","type":"ui"},{"timestamp":1796398713.159,"category":"console","data":{"arguments":["App ready"],"logger":"console"},"level":"log","message":"App ready"},{"timestamp":1796398713.189,"category":"electron","message":"app.session-created","type":"ui"},{"timestamp":1796398713.192,"category":"console","data":{"arguments":["(node:10503) [DEP0040] DeprecationWarning: The `punycode` module is deprecated. Please use a userland alternative instead.\n(Use `Discord --trace-deprecation ...` to show where the warning was created)"],"logger":"console"},"level":"error","message":"(node:10503) [DEP0040] DeprecationWarning: The `punycode` module is deprecated. Please use a userland alternative instead.\n(Use `Discord --trace-deprecation ...` to show where the warning was created)"},{"timestamp":1796398713.193,"category":"console","data":{"arguments":["Starting app."],"logger":"console"},"level":"log","message":"Starting app."},{"timestamp":1796398713.194,"category":"console","data":{"arguments":["Starting updater."],"logger":"console"},"level":"log","message":"Starting updater."},{"timestamp":1796398713.196,"category":"console","data":{"arguments":["splashScreen.initSplash(false)"],"logger":"console"},"level":"log","message":"splashScreen.initSplash(false)"},{"timestamp":1796398713.197,"category":"console","data":{"arguments":["splashScreen.launchMainWindow: false"],"logger":"console"},"level":"log","message":"splashScreen.launchMainWindow: false"},{"timestamp":1796398713.197,"category":"console","data":{"arguments":["fatal: Error: Cannot find module 'discord_desktop_core'\nRequire stack:\n- /nix/store/zmhq2vjwj7y2y9z475ihrrdzbfz3f6r6-discord-unwrapped-1.0.171/opt/Discord/resources/app.asar/bundle.js\nError: Cannot find module 'discord_desktop_core'\nRequire stack:\n- /nix/store/zmhq2vjwj7y2y9z475ihrrdzbfz3f6r6-discord-unwrapped-1.0.171/opt/Discord/resources/app.asar/bundle.js\n    at node:internal/modules/cjs/loader:1571:15\n    at Module._resolveFilename (node:electron/js2c/browser_init:1:143908)\n    at wrapResolveFilename (node:internal/modules/cjs/loader:1125:27)\n    at defaultResolveImplForCJSLoading (node:internal/modules/cjs/loader:1149:10)\n    at resolveForCJSWithHooks (node:internal/modules/cjs/loader:1176:12)\n    at Module._load (node:internal/modules/cjs/loader:1348:5)\n    at wrapModuleLoad (node:internal/modules/cjs/loader:268:19)\n    at Module.require (node:internal/modules/cjs/loader:1681:12)\n    at EventEmitter.<anonymous> (/nix/store/zmhq2vjwj7y2y9z475ihrrdzbfz3f6r6-discord-unwrapped-1.0.171/opt/Discord/resources/app.asar/bundle.js:10:14604)\n    at EventEmitter.wrapper (node:events:639:12)"],"logger":"console"},"level":"error","message":"fatal: Error: Cannot find module 'discord_desktop_core'\nRequire stack:\n- /nix/store/zmhq2vjwj7y2y9z475ihrrdzbfz3f6r6-discord-unwrapped-1.0.171/opt/Discord/resources/app.asar/bundle.js\nError: Cannot find module 'discord_desktop_core'\nRequire stack:\n- /nix/store/zmhq2vjwj7y2y9z475ihrrdzbfz3f6r6-discord-unwrapped-1.0.171/opt/Discord/resources/app.asar/bundle.js\n    at node:internal/modules/cjs/loader:1571:15\n    at Module._resolveFilename (node:electron/js2c/browser_init:1:143908)\n    at wrapResolveFilename (node:internal/modules/cjs/loader:1125:27)\n    at defaultResolveImplForCJSLoading (node:internal/modules/cjs/loader:1149:10)\n    at resolveForCJSWithHooks (node:internal/modules/cjs/loader:1176:12)\n    at Module._load (node:internal/modules/cjs/loader:1348:5)\n    at wrapModuleLoad (node:internal/modules/cjs/loader:268:19)\n    at Module.require (node:internal/modules/cjs/loader:1681:12)\n    at EventEmitter.<anonymous> (/nix/store/zmhq2vjwj7y2y9z475ihrrdzbfz3f6r6-discord-unwrapped-1.0.171/opt/Discord/resources/app.asar/bundle.js:10:14604)\n    at EventEmitter.wrapper (node:events:639:12)"}],"sdkProcessingMetadata":{"dynamicSamplingContext":{"environment":"stable","release":"discord-desktop-dcbb79e1f531effaec169ad1d77c64e93126ac26","public_key":"d2558f321dfc7ab68366d8258fd256c7","trace_id":"93fb884555134c78932ab673169175de","org_id":"64374"}},"debug_meta":{"images":[{"type":"sourcemap","code_file":"app:///bundle.js","debug_id":"f6528b33-5dcc-5067-b933-feb028cc00ef"}]},"extra":{"release_channel":"stable","sentry":{"environment":"stable","release":"discord-desktop-dcbb79e1f531effaec169ad1d77c64e93126ac26","dist":"stable-linux-x64"},"wm":"Hyprland,unknown","runtime_environment":"native","display_server":"wayland","distro":"NixOS 27.05 (Axolotl)"}}
blackbox: 12/4/2026, 4:38:33 PM GMT+1 2 Discord starting: {"releaseChannel":"stable","sentryDist":"stable-linux-x64","sentryRelease":"discord-desktop-dcbb79e1f531effaec169ad1d77c64e93126ac26","version":"1.0.171","disableUpdater":false}, modulepath: /home/mrmyxa/.config/discord/module_data
[10503:1204/163837.504942:ERROR:content/browser/browser_main_loop.cc:279] GLib-GObject: ../gobject/gsignal.c:2723: instance '0x1bcc0166bd40' has no handler with id '942'
blackbox: 12/4/2026, 4:38:37 PM GMT+1 3 before-quit
```
### Additional context

_No response_

### System metadata

~ ❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.7, NixOS, 27.05 (Axolotl), 27.05.20261201.c555305`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/59pnz1gpkii5dk7yqicznp9b4rxcnp63-source`

### Notify maintainers

@Artturin @4evy @Infinidoge @jopejoe1 @Scrumplex @sophiebsw

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/597546
