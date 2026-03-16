From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: electron_39
Date: Mon, 16 Mar 2026 07:52:21 +0000
Message-ID: <500331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500331
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Build a package that depends on *electron_39*

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/324115563

### Relevant log output

```console
error: Cannot build '/nix/store/n7025l407si7g6x5xb9sppcwb3pkf26i-electron-unwrapped-39.8.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/5s4qgbi7i3b72rg0kys1hasragr6b6zh-electron-unwrapped-39.8.2-headers
         /nix/store/pcj6wz8dvxh4m0kj07xvmjprf60aw2fg-electron-unwrapped-39.8.2
       Last 25 log lines:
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
       > applying patch /nix/store/fgsk638kdymd7gk10vs6q9yvxhqh6lkh-39-angle-patchdir.patch
       > can't find file to patch at input line 5
       > Perhaps you used the wrong -p or --strip option?
       > The text leading up to this was:
       > --------------------------
       > |diff --git a/patches/config.json b/patches/config.json
       > |index f5dbe8600f..9e1e5e0704 100644
       > |--- a/patches/config.json
       > |+++ b/patches/config.json
       > --------------------------
       > File to patch:
       > Skip this patch? [y]
       > Skipping patch.
       > 1 out of 1 hunk ignored
       For full logs, run:
         nix log /nix/store/n7025l407si7g6x5xb9sppcwb3pkf26i-electron-unwrapped-39.8.2.drv
```

### Additional context

Should be fixed by #500223

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.7, NixOS, 26.05 (Yarara), 26.05.20260313.c06b4ae`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.1`
 - nixpkgs: `/nix/store/2dq7fygjqxv4k5173kr1b6vimi38jjsb-source`

### Notify maintainers

@TomaSajt @yayayayaka @teutat3s 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/500331
