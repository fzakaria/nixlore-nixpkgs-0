From: "gaykitty" <gaykitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: monado
Date: Sat, 25 Apr 2026 20:35:45 +0000
Message-ID: <513460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513460
X-GitHub-Login: gaykitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

- Attempt to install package
- Nix builds from source to to hydra failure
- Build fails

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/326833267

### Relevant log output

```console
[ 98%] Linking CXX executable monado-service
/nix/store/p2vkw5s89ff1fs2d2rxqxiqil9s0jpcm-binutils-2.46/bin/ld.bfd: /nix/store/zxv5lvw7cks51ynsim6q25m0f6dx16dr-openvr-2.15.6/lib/libopenvr_api.so: undefined reference to `Json::Value::isMember(char const*) const'
/nix/store/p2vkw5s89ff1fs2d2rxqxiqil9s0jpcm-binutils-2.46/bin/ld.bfd: /nix/store/zxv5lvw7cks51ynsim6q25m0f6dx16dr-openvr-2.15.6/lib/libopenvr_api.so: undefined reference to `Json::Value::operator[](char const*)'
/nix/store/p2vkw5s89ff1fs2d2rxqxiqil9s0jpcm-binutils-2.46/bin/ld.bfd: /nix/store/zxv5lvw7cks51ynsim6q25m0f6dx16dr-openvr-2.15.6/lib/libopenvr_api.so: undefined reference to `Json::Value::operator[](char const*) const'
collect2: error: ld returned 1 exit status
make[2]: *** [src/xrt/targets/sdl_test/CMakeFiles/sdl-test.dir/build.make:253: src/xrt/targets/sdl_test/sdl-test] Error 1
make[1]: *** [CMakeFiles/Makefile2:4611: src/xrt/targets/sdl_test/CMakeFiles/sdl-test.dir/all] Error 2
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.80, NixOS, 25.11 (Xantusia), 25.11.20260407.4e92bbc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - nixpkgs: `/nix/store/85f9midijl8vwcf3qs9pmf3s5n13s5nc-source`

### Notify maintainers


@Scrumplex 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/513460
