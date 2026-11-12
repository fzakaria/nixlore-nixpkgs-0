From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mistral-vibe
Date: Thu, 12 Nov 2026 14:33:30 +0000
Message-ID: <587218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587218
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`environment.systemPackages = [ pkgs.mistral-vibe ];`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/352423929

### Relevant log output

```console
vibe-rs>   thread 'main' (785) panicked at /build/vibe-rs-3.1.0-vendor/source-registry-0/aws-lc-sys-0.45.0/builder/main.rs:767:9:
vibe-rs>   AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.
vibe-rs>   Set AWS_LC_SYS_SYSTEM_DIR to point at an install, provide OPENSSL_DIR, or unset AWS_LC_SYS_USE_SYSTEM to build from source.
vibe-rs>   Re-run with `-vv` to see why each discovered candidate was rejected.
vibe-rs>   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```

### Additional context

Might be related to https://github.com/NixOS/nixpkgs/issues/570938.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.1, NixOS, 26.05 (Yarara), 26.05.20261031.fa13731`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/ynli8w1x8fz27pl1cgyqj05dyb7lngxv-source`


### Notify maintainers

@GaetanLepage @shikanime @mana-byte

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
GitHub: https://github.com/NixOS/nixpkgs/issues/587218
