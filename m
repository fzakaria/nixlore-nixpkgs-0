From: "mathaimp" <mathaimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python313Packages.rapidocr: not supported on aarch64-linux
Date: Sun, 09 Nov 2025 16:17:21 +0000
Message-ID: <460094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460094
X-GitHub-Login: mathaimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The `python313Packages.rapidocr` package has a contradictory platform configuration where `aarch64-linux` appears in both `meta.platforms` and `meta.badPlatforms`.

### Steps to reproduce

1. Try to build or use `python313Packages.rapidocr` on an `aarch64-linux` system
2. Get error: "Package 'python3.13-rapidocr-3.4.1' is not available on the requested hostPlatform"

### Expected behaviour

The package should be available on `aarch64-linux` since it's listed in `meta.platforms`.

### Screenshots

_No response_

### Relevant log output

```console
error: Package ‘python3.13-rapidocr-3.4.1’ in /nix/store/js3h59i67va69xbf90pdvcabd0ddqkcg-source/pkgs/development/python-modules/rapidocr/default.nix:117 is not available on the requested hostPlatform:
         hostPlatform.system = "aarch64-linux"
         package.meta.platforms = [
           "aarch64-linux"
           "armv5tel-linux"
           "armv6l-linux"
           "armv7a-linux"
           "armv7l-linux"
           "i686-linux"
           "loongarch64-linux"
           "m68k-linux"
           "microblaze-linux"
           "microblazeel-linux"
           "mips-linux"
           "mips64-linux"
           "mips64el-linux"
           "mipsel-linux"
           "powerpc-linux"
           "powerpc64-linux"
           "powerpc64le-linux"
           "riscv32-linux"
           "riscv64-linux"
           "s390-linux"
           "s390x-linux"
           "x86_64-linux"
           "x86_64-darwin"
           "aarch64-darwin"
           "aarch64-windows"
           "x86_64-windows"
           "i686-windows"
           "i686-freebsd"
           "x86_64-freebsd"
           "aarch64-freebsd"
         ]
         package.meta.badPlatforms = [
           "aarch64-linux"
         ]
       , refusing to evaluate.
```

### Additional context

_No response_

### System metadata

- system: `"aarch64-linux"`
 - host os: `Linux 6.12.47, NixOS, 25.11 (Xantusia), 25.11.20251015.544961d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/rcsmdj802sk3w9l8m0b0bvdy0jiw2wgr-source`

### Notify maintainers

@pluiedev 


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/460094
