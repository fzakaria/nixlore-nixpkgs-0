From: "ch0udry" <ch0udry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Incus
Date: Tue, 24 Feb 2026 23:51:33 +0000
Message-ID: <493849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493849
X-GitHub-Login: ch0udry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
building the system configuration...
error: Cannot build '/nix/store/wia71l2ym7w60y9qg5wlrk33xm4si845-python3.13-sphin
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/4b5fhjs91qz1jh88gk57sw8sf0xswybq-python3.13-sphinx-prompt-1.1
         /nix/store/dpypfbkbzif2ipgf9f4f6vc3mvqs2s2l-python3.13-sphinx-prompt-1.1
       Last 25 log lines:
       >     return Module(
       >         self._package.name,
       >     ...<2 lines>...
       >         includes=includes,
       >     )
       >   File "/nix/store/2dib1lsk6gr6wafnkx1d1jhf43miaph1-python3.13-poetry-co
       >     PackageInclude(
       >     ~~~~~~~~~~~~~~^
       >         self._path,
       >         ^^^^^^^^^^^
       >     ...<3 lines>...
       >         target=package.get("to"),
       >         ^^^^^^^^^^^^^^^^^^^^^^^^^
       >     )
       >     ^
       >   File "/nix/store/2dib1lsk6gr6wafnkx1d1jhf43miaph1-python3.13-poetry-co
       >     self.check_elements()
       >     ~~~~~~~~~~~~~~~~~~~^^
       >   File "/nix/store/2dib1lsk6gr6wafnkx1d1jhf43miaph1-python3.13-poetry-co
       >     raise ValueError(
       >         f"{self._base / self._include} does not contain any element"
       >     )
       > ValueError: /build/source/sphinx-prompt does not contain any element
       >
       > ERROR Backend subprocess exited when trying to invoke build_wheel
       For full logs, run:
         nix log /nix/store/wia71l2ym7w60y9qg5wlrk33xm4si845-python3.13-sphinx-pr
error: Cannot build '/nix/store/7538yddsys5ai6av6rknngz8c3h27az7-python3.13-sphin
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/fd0wjp6hwndw9apd2hfl1qif567iirca-python3.13-sphinx-notfound-p
         /nix/store/qcdv1v8g6z2g92x994nmnznwpj0i6dfx-python3.13-sphinx-notfound-p
         /nix/store/vmnwdgrp5kmm8wfgwwavbax9c5qrqfni-python3.13-sphinx-notfound-p
error: Cannot build '/nix/store/hbansnbhr7cfj37yzycdmwsj5hwflk2y-python3-3.13.12-
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/zvd2ak0lpxgqkmhzwg8vcdv5d48rhdwc-python3-3.13.12-env
error: Cannot build '/nix/store/dzmryv2simbln93vxvr3ajzbxa8cqnc0-incus-6.21.0.drv
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/6ifz4k5jglab3crr8pp1cl4q0hbzp58d-incus-6.21.0
         /nix/store/81v7r2yj1j4h14afvsd7mi4jbw2crxmk-incus-6.21.0-agent_loader
         /nix/store/i7yzzmy1axfanp9llhx7wjc5hkzbw3lp-incus-6.21.0-doc
error: Cannot build '/nix/store/dzmryv2simbln93vxvr3ajzbxa8cqnc0-incus-6.21.0.drv
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/6ifz4k5jglab3crr8pp1cl4q0hbzp58d-incus-6.21.0
         /nix/store/81v7r2yj1j4h14afvsd7mi4jbw2crxmk-incus-6.21.0-agent_loader
         /nix/store/i7yzzmy1axfanp9llhx7wjc5hkzbw3lp-incus-6.21.0-doc
error: Cannot build '/nix/store/rp08jddmp3y7f3karkj7qjj446zclzs6-unit-incus-startup.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/84kv89k6h6lsrdpdwrjgng6sw97fbxi4-unit-incus-startup.service
error: Cannot build '/nix/store/k7q6kxxr7hpsl8bb70c4aw5qswzspc9l-unit-script-incus-preseed-start.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/sjc2wid75w2q1nfk7a2b4d7wdcnnv9pc-unit-script-incus-preseed-start
error: Cannot build '/nix/store/y1d7xasx131fnjr9pp99vb806han3i53-system-units.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/c3gzrxgaic5z571nib0x8b5ql36gnn62-system-units
error: Cannot build '/nix/store/y0h95d1yd4gdkxz9a1v4xrv4p5lwi5la-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/h9j3pa72jv4904idas5az51vw2m58abk-etc
error: Cannot build '/nix/store/h7m70jwimsjk318ra2z7jxs877y873v0-nixos-system-nixos-26.05.20260223.2fc6539.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3ddzn1z9klpyxzxa1k7gnavkwf3f9jmg-nixos-system-nixos-26.05.20260223.2fc6539
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/etc/nixos#nixosConfigurations."nixos".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```
### Additional context

_No response_

### System metadata
```
[chmfhm@nixos:/etc/nixos]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.3, NixOS, 26.05 (Yarara), 26.05.20260223.2fc6539`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/zkrz054gvl1dcxkw25d8lgx8l10px665-source`
```
### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/493849
