From: "ojsef39" <ojsef39@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clang: not pulled from cache using nixos-unstable instead of nixpks-unstable
Date: Fri, 05 Sep 2025 07:57:35 +0000
Message-ID: <440352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440352
X-GitHub-Login: ojsef39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When my mac tries to build clang 19.1.7 it will fail because im on macos 26?

### Steps to reproduce

- Install macos 26
- Build clang 19.1.7

### Expected behaviour

Successful build

### Screenshots

_No response_

### Relevant log output

```console
...skipping...
--
/nix/var/nix/builds/nix-build-llvm-19.1.7.drv-2423-1573114780/llvm-src-19.1.7/llvm/build/unittests/TargetParser/./TargetParserTests --gtest_filter=HostTest.getMacOSHostVersion
--
/nix/var/nix/builds/nix-build-llvm-19.1.7.drv-2423-1573114780/llvm-src-19.1.7/llvm/unittests/TargetParser/Host.cpp:452: Failure
Expected equality of these values:
SystemVersion.getMajor()
Which is: 26
HostVersion.getMajor()
Which is: 16
 
 
/nix/var/nix/builds/nix-build-llvm-19.1.7.drv-2423-1573114780/llvm-src-19.1.7/llvm/unittests/TargetParser/Host.cpp:452
Expected equality of these values:
SystemVersion.getMajor()
Which is: 26
HostVersion.getMajor()
Which is: 16
 


┃        > Total Discovered Tests: 61827
┃        >   Skipped          :    32 (0.05%)
┃        >   Unsupported      :  2551 (4.13%)
┃        >   Passed           : 59064 (95.53%)
┃        >   Expectedly Failed:   179 (0.29%)
┃        >   Failed           :     1 (0.00%)
```

### Additional context

_No response_

### System metadata

```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.0.0, macOS 26.0`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.8.2) 2.30.1`
 - nixpkgs: `/nix/store/ibws0zkigqq72l9269vx70isbcg5r0hp-source`
```

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/440352
