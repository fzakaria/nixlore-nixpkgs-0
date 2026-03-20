From: "AndrielFR" <AndrielFR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: heroic
Date: Fri, 20 Mar 2026 19:46:23 +0000
Message-ID: <501725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501725
X-GitHub-Login: AndrielFR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix build nixpkgs#heroic`

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

it doesn't have tried to build it yet

### Relevant log output

```console
error: Cannot build '/nix/store/z80dglj9c6x9b3zgjnmlq10gbd1nd4ds-electron-unwrapped-39.8.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/1pdgwd4q09cm1nrbsjh9kfjy3m8s5ypf-electron-unwrapped-39.8.2-headers
         /nix/store/wrl72z8mp4l89f2bni5qyha8x40ngnh0-electron-unwrapped-39.8.2
       Last 25 log lines:
       > patching file build/toolchain/linux/unbundle/BUILD.gn
       > applying patch /nix/store/fjrcvjbm60cyssfsh24y1fjhb3m4af9g-no-build-timestamps.patch
       > patching file build/compute_build_timestamp.py
       > Hunk #1 succeeded at 101 (offset 7 lines).
       > applying patch /nix/store/kysac7gkm7480yqa85v494kh4vycc97q-angle-wayland-include-protocol.patch
       > patching file third_party/angle/BUILD.gn
       > Hunk #1 succeeded at 644 (offset 155 lines).
       > Hunk #2 succeeded at 1209 (offset 130 lines).
       > patching file third_party/angle/src/third_party/volk/BUILD.gn
       > applying patch /nix/store/p57bs1svsz91d2vm41knifi2j327zlxs-chromium-initial-prefs.patch
       > patching file chrome/browser/first_run/first_run_internal_linux.cc
       > applying patch /nix/store/1d8fcw1bk4cc352apzsbgih3jmlbilnh-chromium-141-rust.patch
       > patching file build/config/compiler/BUILD.gn
       > Hunk #1 succeeded at 1953 (offset 42 lines).
       > applying patch /nix/store/zjkdgalr5dfh9vms6yfjnfinck2sjh6z-chromium-136-nodejs-assert-minimal-version-instead-of-exact-match.patch
       > patching file third_party/node/check_version.js
       > applying patch /nix/store/vib1rhbsvpl34582zsa2glq8pzl7z2xg-chromium-138-rust-1.86-mismatched_lifetime_syntaxes.patch
       > patching file build/rust/cargo_crate.gni
       > Hunk #1 succeeded at 324 with fuzz 2 (offset 14 lines).
       > applying patch /nix/store/1rh5mwg9vxra2bbadh2saxzscfpxf5w4-chromium-142-Backport-Add-missing-include-for-FormFieldData-type-completeness.patch
       > patching file components/autofill/core/browser/form_parsing/autofill_scanner.h
       > applying patch /nix/store/mplyzscbw4g4fbfr9bhvy1wsncnpjfbv-39-angle-patchdir.patch
       > patching file electron/patches/config.json
       > Hunk #1 FAILED at 14.
       > 1 out of 1 hunk FAILED -- saving rejects to file electron/patches/config.json.rej
       For full logs, run:
         nix log /nix/store/z80dglj9c6x9b3zgjnmlq10gbd1nd4ds-electron-unwrapped-39.8.2.drv
error: Cannot build '/nix/store/z80dglj9c6x9b3zgjnmlq10gbd1nd4ds-electron-unwrapped-39.8.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/1pdgwd4q09cm1nrbsjh9kfjy3m8s5ypf-electron-unwrapped-39.8.2-headers
         /nix/store/wrl72z8mp4l89f2bni5qyha8x40ngnh0-electron-unwrapped-39.8.2
       Last 25 log lines:
       > patching file build/toolchain/linux/unbundle/BUILD.gn
       > applying patch /nix/store/fjrcvjbm60cyssfsh24y1fjhb3m4af9g-no-build-timestamps.patch
       > patching file build/compute_build_timestamp.py
       > Hunk #1 succeeded at 101 (offset 7 lines).
       > applying patch /nix/store/kysac7gkm7480yqa85v494kh4vycc97q-angle-wayland-include-protocol.patch
       > patching file third_party/angle/BUILD.gn
       > Hunk #1 succeeded at 644 (offset 155 lines).
       > Hunk #2 succeeded at 1209 (offset 130 lines).
       > patching file third_party/angle/src/third_party/volk/BUILD.gn
       > applying patch /nix/store/p57bs1svsz91d2vm41knifi2j327zlxs-chromium-initial-prefs.patch
       > patching file chrome/browser/first_run/first_run_internal_linux.cc
       > applying patch /nix/store/1d8fcw1bk4cc352apzsbgih3jmlbilnh-chromium-141-rust.patch
       > patching file build/config/compiler/BUILD.gn
       > Hunk #1 succeeded at 1953 (offset 42 lines).
       > applying patch /nix/store/zjkdgalr5dfh9vms6yfjnfinck2sjh6z-chromium-136-nodejs-assert-minimal-version-instead-of-exact-match.patch
       > patching file third_party/node/check_version.js
       > applying patch /nix/store/vib1rhbsvpl34582zsa2glq8pzl7z2xg-chromium-138-rust-1.86-mismatched_lifetime_syntaxes.patch
       > patching file build/rust/cargo_crate.gni
       > Hunk #1 succeeded at 324 with fuzz 2 (offset 14 lines).
       > applying patch /nix/store/1rh5mwg9vxra2bbadh2saxzscfpxf5w4-chromium-142-Backport-Add-missing-include-for-FormFieldData-type-completeness.patch
       > patching file components/autofill/core/browser/form_parsing/autofill_scanner.h
       > applying patch /nix/store/mplyzscbw4g4fbfr9bhvy1wsncnpjfbv-39-angle-patchdir.patch
       > patching file electron/patches/config.json
       > Hunk #1 FAILED at 14.
       > 1 out of 1 hunk FAILED -- saving rejects to file electron/patches/config.json.rej
       For full logs, run:
         nix log /nix/store/z80dglj9c6x9b3zgjnmlq10gbd1nd4ds-electron-unwrapped-39.8.2.drv
error: Cannot build '/nix/store/shfmxwizhkx0zf5pj027a0sv95x13ajq-heroic-unwrapped-2.20.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/hlwfbm62py7z9sdkxa2hn9ln0h76rzp6-heroic-unwrapped-2.20.1
error: Cannot build '/nix/store/5ymii0cq00b6qpcypnk2c8ryljdfb5qh-heroic-2.20.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/yw591rpmm69kw5j8y29rgf7kvg3s0g5s-heroic-2.20.1
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.2-cachyos-lto, NixOS, 26.05 (Yarara), 26.05.20260305.917fec9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"home-manager, nixos-25.05"`
 - nixpkgs: `/nix/store/9c4xdyyrn0413jvj2vs8g2za0m3cqw48-nixpkgs/nixpkgs`

### Notify maintainers

@TomaSajt @iedame @keenanweaver @DieracDelta @Golbinex 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/501725
