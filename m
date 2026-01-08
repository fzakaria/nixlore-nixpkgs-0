From: "just1602" <just1602@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: openbao
Date: Thu, 08 Jan 2026 03:10:10 +0000
Message-ID: <477957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477957
X-GitHub-Login: just1602
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Since the bump of the `openbao` package to 2.4.4 it fails to build with an error related to `openbao-ui`.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/318073266/nixlog/1

### Relevant log output

```console
penbao-ui> ⠋ cleaning upBuild Error (broccoli-persistent-filter:CleanCSSFilter)
openbao-ui> util.isRegExp is not a function
openbao-ui>
openbao-ui> Stack Trace and Error Report: /build/error.dump.a81c7a3d128743f52ffbf38d7ad8a04f.log
error: builder for '/nix/store/wxrpqv4lj0h0mxfpl9qhvx1dw53vbp37-openbao-ui-2.4.4.drv' failed with exit code 1;
       last 25 log lines:
       >   Why you should do it regularly: https://github.com/browserslist/update-db#readme
       > Browserslist: browsers data (caniuse-lite) is 14 months old. Please run:
       >   npx update-browserslist-db@latest
       >   Why you should do it regularly: https://github.com/browserslist/update-db#readme
       > Browserslist: browsers data (caniuse-lite) is 14 months old. Please run:
       >   npx update-browserslist-db@latest
       >   Why you should do it regularly: https://github.com/browserslist/update-db#readme
       > Browserslist: browsers data (caniuse-lite) is 14 months old. Please run:
       >   npx update-browserslist-db@latest
       >   Why you should do it regularly: https://github.com/browserslist/update-db#readme
       > Browserslist: browsers data (caniuse-lite) is 14 months old. Please run:
       >   npx update-browserslist-db@latest
       >   Why you should do it regularly: https://github.com/browserslist/update-db#readme
       > ⠏ building... [Babel: ember-modal-dialog > applyPatches]⠋ building... [Babel: ember-modal-dialog > applyPatches]⠙ building... [Babel: ember-modifier > applyPatches]⠹ building... [Babel: @embroider/util > applyPatches]⠸ building... [Babel: @ember-decorators/utils > applyPatches]⠼ building... [Babel: ember-power-select > applyPatches]⠴ building... [Babel: ember-qrcode-shim > applyPatches]⠦ building... [SVGOFilter > applyPatches]⠧ building... [SVGOFilter > applyPatches]⠇ building... [SVGOFilter > applyPatches]⠏ building... [Babel: ember-svg-jar > applyPatches]Browserslist: caniuse-lite is outdated. Please run:
       >   npx browserslist@latest --update-db
       >   Why you should do it regularly: https://github.com/browserslist/browserslist#browsers-data-updating
       > ⠋ building... [Babel: ember-svg-jar > applyPatches]⠙ building... [Babel: ember-composable-helpers > applyPatches]⠹ building... [Babel: @hashicorp/design-system-components > applyPatches]⠸ building... [Babel: @hashicorp/design-system-components > applyPatches]⠼ building... [Babel: @hashicorp/design-system-components > applyPatches]⠴ building... [Babel: ember-composable-helpers > applyPatches]⠦ building... [Babel: core > applyPatches]⠧ building... [Babel: core > applyPatches]⠇ building... [Babel: core > applyPatches]unexpectedly found "{{#if this.showConf" when slicing source, but expected "@destinationElement"
       > unexpectedly found "{{#if this.sho" when slicing source, but expected "@renderInPlace"
       > ⠏ building... [Babel: core > applyPatches]⠋ building... [Babel: core > applyPatches]⠙ building... [TemplateCompiler > applyPatches]⠹ building... [Babel: kubernetes > applyPatches]⠸ building... [Babel: kubernetes > applyPatches]⠼ building... [Babel: open-api-explorer > applyPatches]⠴ building... [ember-auto-import-analyzer]⠦ building... [TemplateCompiler > applyPatches]⠧ building... [Babel: pki > applyPatches]⠇ building... [Babel: pki > applyPatches]⠋ cleaning upcleaning up...
       > ⠋ cleaning upBuild Error (broccoli-persistent-filter:CleanCSSFilter)
       >
       > util.isRegExp is not a function
       >
       >
       > Stack Trace and Error Report: /build/error.dump.a81c7a3d128743f52ffbf38d7ad8a04f.log
       For full logs, run:
         nix log /nix/store/wxrpqv4lj0h0mxfpl9qhvx1dw53vbp37-openbao-ui-2.4.4.drv
error: 1 dependencies of derivation '/nix/store/ddva7j2nj9did35x12q803ajmdyc9ifa-openbao-2.4.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nhrqmz7c9g19rxp432swymajn270vq1m-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bjaa1jls52w1313ggrdd0s4rwqj6mlmm-openbao-2.4.4_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7fqwlzrlcmk0ak3vr8q0hakq1bfdgiqh-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/c28x7fbg1lpzp0p6lf6v6mbdmwmwjqfs-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3gcgksk6r2ic15ms1z463bj743zfs7xx-dbus-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mm49awrfz8kqg8kjawxariy1kcw2mq32-unit-accounts-daemon.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/s5xc684gdziq71xn56i6gbx7dhdcn19x-X-Restart-Triggers-polkit.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qn22n2kryzh0yn257cq33m868hd548vf-system_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/11cb6a0m6ykqlg4drs4wdfgr9bjv3x2f-man-cache.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cph11mpvij4nva1fd8r8ld6fhm0rg272-nixos-system-riot-26.05.20260107.5912c17.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.62, NixOS, 26.05 (Yarara), 26.05.20260107.5912c17`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.0-pre20260107-dev_1bd3816
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/goldman/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/goldman/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/goldman/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/goldman/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/4pdzcvzb4wnvl5dw1d71hjsb9zlffviy-lix-2.95.0-pre20260107-dev_1bd3816/share`
 - nixpkgs: `/nix/store/sbar1dcjq25m656wyhndzg3m77ayrwfm-source`

### Notify maintainers

@emilylange @brianmay 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/477957
