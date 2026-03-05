From: "rkjnsn" <rkjnsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rquickshare
Date: Thu, 05 Mar 2026 05:31:13 +0000
Message-ID: <496787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496787
X-GitHub-Login: rkjnsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

According to [hydra](https://hydra.nixos.org/job/nixos/release-25.11/nixpkgs.rquickshare.x86_64-linux), it last successfully built on 2026-02-06.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/321946703

### Relevant log output

```console
Executing tauriBuildHook
/build/source/app/main/src-tauri /build/source
cargo-tauri.hook cargoFlags: -j 4 --target x86_64-unknown-linux-gnu --offline --profile release
cargo-tauri.hook tauriFlags: --bundles deb --target x86_64-unknown-linux-gnu
        Info Looking up installed tauri packages to check mismatched versions...
       Error Found version mismatched Tauri packages. Make sure the NPM package and Rust crate versions are on the same major/minor releases:
tauri (v2.2.0) : @tauri-apps/api (v2.0.3)
tauri-plugin-dialog (v2.2.0) : @tauri-apps/plugin-dialog (v2.0.1)
tauri-plugin-shell (v2.2.0) : @tauri-apps/plugin-shell (v2.0.1)
tauri-plugin-notification (v2.2.0) : @tauri-apps/plugin-notification (v2.0.0)
tauri-plugin-autostart (v2.2.0) : @tauri-apps/plugin-autostart (v2.0.0)
tauri-plugin-clipboard-manager (v2.2.0) : @tauri-apps/plugin-clipboard-manager (v2.0.0)
tauri-plugin-store (v2.2.0) : @tauri-apps/plugin-store (v2.1.0)
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.60, NixOS, 25.11 (Xantusia), 25.11.1056.d9bc5c7dceb3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"home-manager-25.11.tar.gz, nixos-25.11"`
 - channels(rkjnsn): `"nixos-22.05-22.05, nixos-unstable"`
 - nixpkgs: `/nix/store/whilq7inyndwdakb4syfvjprdmj2bb7g-nixos-25.11/nixos`

### Notify maintainers

@PerchunPak @luftmensch-luftmensch @sarunint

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
GitHub: https://github.com/NixOS/nixpkgs/issues/496787
