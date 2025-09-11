From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: aseprite
Date: Thu, 11 Sep 2025 16:19:10 +0000
Message-ID: <442082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442082
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce
```bash
nix build nixpkgs#aseprite
```
### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
aseprite> CMake Deprecation Warning at laf/clip/CMakeLists.txt:4 (cmake_minimum_required):
aseprite>   Compatibility with CMake < 3.10 will be removed from a future version of
aseprite>   CMake.
aseprite>
aseprite>   Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
aseprite>   to tell CMake that the project requires at least <min> but has been updated
aseprite>   to work with policies introduced by <max> or earlier.
aseprite>
aseprite>
aseprite> -- Looking for include file xcb/xcb.h
aseprite> -- Looking for include file xcb/xcb.h - not found
aseprite> CMake Error at laf/clip/CMakeLists.txt:76 (message):
aseprite>   xcb/xcb.h not found, install libxcb-dev package
aseprite>
aseprite>
aseprite> -- Configuring incomplete, errors occurred!
error: builder for '/nix/store/7z8jp3m6pz7rmpkpkpfgqxspjk8czbwl-aseprite-1.3.13.drv' failed with exit code 1;
       last 25 log lines:
       > -- Checking support for ARCHIVE_CRYPTO_SHA512_OPENSSL
       > -- Checking support for ARCHIVE_CRYPTO_SHA512_OPENSSL -- found
       > -- Performing Test HAVE_VISIBILITY_ATTR
       > -- Performing Test HAVE_VISIBILITY_ATTR - Success
       > -- Performing Test HAVE_BUILTIN_EXPECT
       > -- Performing Test HAVE_BUILTIN_EXPECT - Success
       > -- Performing Test CMAKE_HAVE_LIBC_PTHREAD
       > -- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
       > -- Found Threads: TRUE
       > CMake Deprecation Warning at laf/clip/CMakeLists.txt:4 (cmake_minimum_required):
       >   Compatibility with CMake < 3.10 will be removed from a future version of
       >   CMake.
       >
       >   Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
       >   to tell CMake that the project requires at least <min> but has been updated
       >   to work with policies introduced by <max> or earlier.
       >
       >
       > -- Looking for include file xcb/xcb.h
       > -- Looking for include file xcb/xcb.h - not found
       > CMake Error at laf/clip/CMakeLists.txt:76 (message):
       >   xcb/xcb.h not found, install libxcb-dev package
       >
       >
       > -- Configuring incomplete, errors occurred!
       For full logs, run:
         nix log /nix/store/7z8jp3m6pz7rmpkpkpfgqxspjk8czbwl-aseprite-1.3.13.drv
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.45, NixOS, 25.11 (Xantusia), 25.11.20250905.8eb28ad`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/6wpzhvnb026lab4b2pzph2qlql4zwasa-source`

### Notify maintainers

@orivej

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/442082
