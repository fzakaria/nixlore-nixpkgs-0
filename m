From: "VitorCBSB" <VitorCBSB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cutter
Date: Tue, 20 Oct 2026 22:28:04 +0000
Message-ID: <576576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576576
X-GitHub-Login: VitorCBSB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`nix build github:NixOS/nixpkgs/nixos-unstable#cutter`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/350018709

### Relevant log output
```console
       Last 25 log lines:
       >     Generated 2081 translation(s) (156 finished and 1925 unfinished)
       > [ 12%] Built target translations
       >
       > AutoUic subprocess error
       > ------------------------
       > The uic process failed to compile
       >   "SRC:/src/widgets/BreakpointWidget.ui"
       > into
       >   "SRC:/build/src/Cutter_autogen/include/ui_BreakpointWidget.h"
       > included by
       >   "SRC:/src/widgets/BreakpointWidget.cpp"
       > Process failed with return value 1
       >
       > Command
       > -------
       > /nix/store/rwsdqvvsjc25l5rx4jxin502wqfpllwa-qtbase-6.12.0/libexec/uic -o /build/source/build/src/Cutter_autogen/include/ui_BreakpointWidget.h /build/source/src/widgets/BreakpointWidget.ui
       >
       > Output
       > ------
       > /build/source/src/widgets/BreakpointWidget.ui: Invalid class name: "AddressableItemList<>"
       > File '/build/source/src/widgets/BreakpointWidget.ui' is not valid
       >
       > make[2]: *** [src/CMakeFiles/Cutter_autogen.dir/build.make:75: src/Cutter_autogen/timestamp] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:209: src/CMakeFiles/Cutter_autogen.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.10, NixOS, 26.11 (Zokor), 26.11.20261015.fe13242`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/jwmz7m1cnrwcg8x6nndy2k3sa63x9sbr-nixpkgs/nixpkgs`

### Notify maintainers

@Mic92

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/576576
