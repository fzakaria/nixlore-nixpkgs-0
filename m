From: "RJGhugo" <RJGhugo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Freecad
Date: Wed, 16 Jul 2025 18:42:37 +0000
Message-ID: <425873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425873
X-GitHub-Login: RJGhugo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

`-- Found LibXml2: /nix/store/ii6cjlj3fjbz4zvygf0f3c4yvi37h56x-libxml2-2.14.4-unstable-2025-06-20/lib/libxml2.so (found version "2.14.4")`
`-- Found LLVM 19.1.7`
`CMake Warning at CMakeLists.txt:344 (message):`
`  Could not find appropriate clang compiler`
``
``
`CMake Warning at CMakeLists.txt:345 (message):`
`  Test-compilation of OpenCL programs can not be done.`
``
``
`-- Test-compilation of OpenCL programs is disabled.`
`-- Missing jsonschema, problems in noiseprofiles.json might go unnoticed`
``
``
`...`
``
`-- Configuring done (22.9s)`
`CMake Error in src/CMakeLists.txt:`
`  Imported target "avif" includes non-existent path`
``
`    "/nix/store/haaq8xdpnm7sir968pfsfdzq9qxhhy1d-libavif-1.3.0/include"`
``
`  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:`
``
`  * The path was deleted, renamed, or moved to another location.`
``
`  * An install or uninstall procedure did not complete successfully.`
``
`  * The installation package was faulty and references files it does not`
`  provide.`
``
``
``
`CMake Error in src/CMakeLists.txt:`
`  Imported target "avif" includes non-existent path`
``
`    "/nix/store/haaq8xdpnm7sir968pfsfdzq9qxhhy1d-libavif-1.3.0/include"`
``
`  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:`
``
`  * The path was deleted, renamed, or moved to another location.`
``
`  * An install or uninstall procedure did not complete successfully.`
``
`  * The installation package was faulty and references files it does not`
`  provide.`

### Steps to reproduce

nix-shell -p freecad
freecad
create new project
--> crash

### Expected behaviour

app starts and runs

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.6, NixOS, 25.11 (Xantusia), 25.11.20250714.62e0f05`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/n8gf8yr0571s1ld4nr6dmk143iv3rvmh-source`


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/425873
