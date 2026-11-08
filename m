From: "thelolcoder2007" <thelolcoder2007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: lk-jwt-service
Date: Sun, 08 Nov 2026 21:42:11 +0000
Message-ID: <585131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/585131
X-GitHub-Login: thelolcoder2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Build `lk-jwt-service` from the nixpkgs repo, checked out at `nixos-unstable`. This issue is also reproducible by building a configuration containing `services.lk-jwt-service.enable = true;`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/352416293

### Relevant log output

```console
thread 'main' (1817) panicked at /build/lk-jwt-service-0.9.0-vendor/source-registry-0/aws-lc-sys-0.44.0/builder/main.rs:767:9:
  AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.
  Set AWS_LC_SYS_SYSTEM_DIR to point at an install, provide OPENSSL_DIR, or unset AWS_LC_SYS_USE_SYSTEM to build from source.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.11-arch1-1, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.4`
 - channels(root): `""`
 - nixpkgs: `/nix/store/zxmin50p67an0f2q26p862w9mxzs5r8w-nixpkgs/nixpkgs`

### Notify maintainers

@kilimnik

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
GitHub: https://github.com/NixOS/nixpkgs/issues/585131
