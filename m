From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: fex
Date: Sat, 28 Nov 2026 08:48:39 +0000
Message-ID: <594505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594505
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

Build `fex` on aarch64-linux

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/354705446

### Relevant log output

```console
[...]

-- Performing Test HAVE_STDATOMIC
-- Performing Test HAVE_STDATOMIC - Success
-- Found OpenGL: /nix/store/4zhp3vbzmc9bynxcyw3hmrz1mwcrl66y-libglvnd-1.7.0/lib/libOpenGL.so
-- The ASM_NASM compiler identification is NASM
-- Found assembler: /nix/store/rf3q1ha9l6m32nhbcmhxiv4v52mx5mx5-nasm-3.02/bin/nasm
-- Performing Test HAVE_FFI_CALL
-- Performing Test HAVE_FFI_CALL - Success
-- Found FFI: /nix/store/qpff97951a4mgdyp1ynl7vw9akfrh27f-libffi-3.8.0/lib/libffi.so
-- Found ZLIB: /nix/store/0cj03jz30pbn4spjb75vxjba5b8q47cs-zlib-1.4/lib/libz.so (found version "1.4")
-- Found LibXml2: /nix/store/5fwi1q0xviw5ijis16lkimpzxq5slglh-libxml2-2.15.4/lib/libxml2.so (found version "2.15.4")
-- Found OpenSSL: /nix/store/39xal23hc5zb3w1m40d7kjz1z4sdpdnp-openssl-3.5.9/lib/libcrypto.so (found version "3.5.9") found components: Crypto
-- Found PkgConfig: /nix/store/mxhdqj87yk1yg6l8kmhp53f4s5zjryjx-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
CMake Error at CMakeLists.txt:680 (install):
  install CODE given unknown argument: "DEPENDS".


CMake Error at CMakeLists.txt:688 (install):
  install CODE given unknown argument: "DEPENDS".


-- Configuring incomplete, errors occurred!
```

### Additional context

Nixpkgs commit 58d0d3e9d527ca7263be6a45d1f86eacdc700dab

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 7.3.4, NixOS, 26.11 (Zokor), 26.11.20261121.2786a2a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.36.0+4`
 - nixpkgs: `/home/dram/code/config`


### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/594505
