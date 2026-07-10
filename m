From: "JonnieCache" <JonnieCache@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: swift
Date: Fri, 10 Jul 2026 12:35:59 +0000
Message-ID: <540320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540320
X-GitHub-Login: JonnieCache
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

This came to me as a dependency of deadbeef.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/336846717

### Relevant log output

```console
┃        > FAILED: stdlib/public/LLVMSupport/CMakeFiles/swiftLLVMSupport-linux-x86_64.dir/Smal…
┃        > /build/build/llvm/./bin/clang++ -DCMARK_STATIC_DEFINE -DGTEST_HAS_RTTI=0 -DLLVM_DIS…
┃        > clang-16-unwrapped: error: unknown argument: '-mtls-dialect=gnu2'
┃        > [13/1339] Building CXX object stdlib/public/CMakeFiles/swiftDemangling-linux-x86_64…
┃        > FAILED: stdlib/public/CMakeFiles/swiftDemangling-linux-x86_64.dir/__/__/lib/Demangl…
┃        > /build/build/llvm/./bin/clang++ -DCMARK_STATIC_DEFINE -DGTEST_HAS_RTTI=0 -DLLVM_DIS…
┃        > clang-16-unwrapped: error: unknown argument: '-mtls-dialect=gnu2'
┃        > [14/1339] Building CXX object stdlib/public/LLVMSupport/CMakeFiles/swiftLLVMSupport…
┃        > FAILED: stdlib/public/LLVMSupport/CMakeFiles/swiftLLVMSupport-linux-x86_64.dir/Smal…
┃        > /build/build/llvm/./bin/clang++ -DCMARK_STATIC_DEFINE -DGTEST_HAS_RTTI=0 -DLLVM_DIS…
┃        > clang-16-unwrapped: error: unknown argument: '-mtls-dialect=gnu2'
┃        > [15/1339] Building CXX object stdlib/public/CMakeFiles/swiftDemangling-linux-x86_64…
┃        > FAILED: stdlib/public/CMakeFiles/swiftDemangling-linux-x86_64.dir/__/__/lib/Demangl…
┃        > /build/build/llvm/./bin/clang++ -DCMARK_STATIC_DEFINE -DGTEST_HAS_RTTI=0 -DLLVM_DIS…
┃        > clang-16-unwrapped: error: unknown argument: '-mtls-dialect=gnu2'
┃        > [16/1339] Building CXX object stdlib/public/LLVMSupport/CMakeFiles/swiftLLVMSupport…
┃        > FAILED: stdlib/public/LLVMSupport/CMakeFiles/swiftLLVMSupport-linux-x86_64.dir/MemA…
┃        > /build/build/llvm/./bin/clang++ -DCMARK_STATIC_DEFINE -DGTEST_HAS_RTTI=0 -DLLVM_DIS…
┃        > clang-16-unwrapped: error: unknown argument: '-mtls-dialect=gnu2'
┃        > [17/1339] No download step for 'libdispatch-linux-x86_64'
┃        > ninja: build stopped: subcommand failed.
```

### Additional context

Complete build log here: https://gist.github.com/JonnieCache/37295dcc7b99dceab667d0b73471378a

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.3, NixOS, 26.11 (Zokor), 26.11.20260705.d407951`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/ifpab9hxqmk2biwy594da8ipxzsp3y4s-source`

### Notify maintainers

@dduan @samasaur @stephank 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/540320
