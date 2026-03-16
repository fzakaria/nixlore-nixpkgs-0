From: "lagerstrom" <lagerstrom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: feishin-1.8.0
Date: Mon, 16 Mar 2026 12:22:19 +0000
Message-ID: <500382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500382
X-GitHub-Login: lagerstrom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Just try to build the package.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/324119291

### Relevant log output

```console
copying src/third_party/zstd/src...
copying src/v8...
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/qn9vd010ylciqv44d6wahrmkshysqphl-cross-compile.patch
patching file build/toolchain/linux/unbundle/BUILD.gn
applying patch /nix/store/fjrcvjbm60cyssfsh24y1fjhb3m4af9g-no-build-timestamps.patch
patching file build/compute_build_timestamp.py
Hunk #1 succeeded at 101 (offset 7 lines).
applying patch /nix/store/kysac7gkm7480yqa85v494kh4vycc97q-angle-wayland-include-protocol.patch
patching file third_party/angle/BUILD.gn
Hunk #1 succeeded at 644 (offset 155 lines).
Hunk #2 succeeded at 1209 (offset 130 lines).
patching file third_party/angle/src/third_party/volk/BUILD.gn
applying patch /nix/store/p57bs1svsz91d2vm41knifi2j327zlxs-chromium-initial-prefs.patch
patching file chrome/browser/first_run/first_run_internal_linux.cc
applying patch /nix/store/1d8fcw1bk4cc352apzsbgih3jmlbilnh-chromium-141-rust.patch
patching file build/config/compiler/BUILD.gn
Hunk #1 succeeded at 1953 (offset 42 lines).
applying patch /nix/store/zjkdgalr5dfh9vms6yfjnfinck2sjh6z-chromium-136-nodejs-assert-minimal-version-instead-of-exact-match.patch
patching file third_party/node/check_version.js
applying patch /nix/store/vib1rhbsvpl34582zsa2glq8pzl7z2xg-chromium-138-rust-1.86-mismatched_lifetime_syntaxes.patch
patching file build/rust/cargo_crate.gni
Hunk #1 succeeded at 324 with fuzz 2 (offset 14 lines).
applying patch /nix/store/1rh5mwg9vxra2bbadh2saxzscfpxf5w4-chromium-142-Backport-Add-missing-include-for-FormFieldData-type-completeness.patch
patching file components/autofill/core/browser/form_parsing/autofill_scanner.h
applying patch /nix/store/mplyzscbw4g4fbfr9bhvy1wsncnpjfbv-39-angle-patchdir.patch
patching file electron/patches/config.json
Hunk #1 FAILED at 14.
1 out of 1 hunk FAILED -- saving rejects to file electron/patches/config.json.rej
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.76, NixOS, 25.11 (Xantusia), 25.11.20260311.0590cd3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/ds2x1l37fidk2b65c4cwg77vp976fbd4-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/500382
