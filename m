From: "zarMarco" <zarMarco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Openfreebuds python-pillow
Date: Wed, 31 Dec 2025 09:43:07 +0000
Message-ID: <475528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475528
X-GitHub-Login: zarMarco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When I try to switch, before I've added openfreebsd as system package, build failed with pillow

`error: Cannot build '/nix/store/29xbrkyg879anpkf9bb525ypmvlbhrm7-openfreebuds.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/70kx09q1f408v3x5h6f6apjgf94p90qj-openfreebuds
         /nix/store/c65gp34s8qbwfd21gk03yhix4kl3fy2q-openfreebuds-dist
       Last 25 log lines:
       >  - Adding openfreebuds_qt/utils/hotkeys/service.py -> openfreebuds_qt/utils/hotkeys/service.py
       >  - Adding openfreebuds_qt/utils/i18n.py -> openfreebuds_qt/utils/i18n.py
       >  - Adding openfreebuds_qt/utils/icon/__init__.py -> openfreebuds_qt/utils/icon/__init__.py
       >  - Adding openfreebuds_qt/utils/icon/dual_connect_device.py -> openfreebuds_qt/utils/icon/dual_connect_device.py
       >  - Adding openfreebuds_qt/utils/icon/qt_icon.py -> openfreebuds_qt/utils/icon/qt_icon.py
       >  - Adding openfreebuds_qt/utils/icon/tray_factory.py -> openfreebuds_qt/utils/icon/tray_factory.py
       >  - Adding openfreebuds_qt/utils/mpris/__init__.py -> openfreebuds_qt/utils/mpris/__init__.py
       >  - Adding openfreebuds_qt/utils/mpris/service.py -> openfreebuds_qt/utils/mpris/service.py
       >  - Adding openfreebuds_qt/utils/qt_utils.py -> openfreebuds_qt/utils/qt_utils.py
       >  - Adding openfreebuds_qt/utils/report_tool.py -> openfreebuds_qt/utils/report_tool.py
       >  - Adding openfreebuds_qt/utils/updater/__init__.py -> openfreebuds_qt/utils/updater/__init__.py
       >  - Adding openfreebuds_qt/utils/updater/service.py -> openfreebuds_qt/utils/updater/service.py
       >  - Adding openfreebuds_qt/version_info.py -> openfreebuds_qt/version_info.py
       >  - Adding openfreebuds-0.17.1.dist-info/RECORD -> openfreebuds-0.17.1.dist-info/RECORD
       > Successfully built openfreebuds-0.17.1-py3-none-any.whl
       > Finished creating a wheel...
       > /build/source/dist /build/source
       > Unpacking to: unpacked/openfreebuds-0.17.1...OK
       > Repacking wheel as ./openfreebuds-0.17.1-py3-none-any.whl...OK
       > /build/source
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for openfreebuds-0.17.1-py3-none-any.whl
       >   - pillow<12.0.0,>=11.0.0 not satisfied by version 12.0.0
       For full logs, run:
         nix log /nix/store/29xbrkyg879anpkf9bb525ypmvlbhrm7-openfreebuds.drv
error: Cannot build '/nix/store/a2snq5mqmg03lga4ysdmw8rnf0m1fip7-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/1an8dkj0c81ppdzi3rnsfwrxlr6148qb-system-path
error: Cannot build '/nix/store/qviladsg2jn5cv9yzd2pmiv8zz70pifq-nixos-system-nixgram-26.05.20251228.c0b0e0f.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/rb9wn566m36cn77ym0lrz6s7hvm881kc-nixos-system-nixgram-26.05.20251228.c0b0e0f
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/home/marco/nixos#nixosConfigurations."nixgram".config.system.build.toplevel' --no-link' returned non-zero exit status 1.`

### Steps to reproduce

Added openfreebuds on system package and nixos-rebuild switch --flake

### Expected behaviour

source openfreebuds accept pillow 12

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

~ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 26.05 (Yarara), 26.05.20251228.c0b0e0f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/xzl5dhddgjxp2p18h5qpkhvlkp8128j1-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/475528
