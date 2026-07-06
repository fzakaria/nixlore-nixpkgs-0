From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: thunderbird-unwrapped (aarch64-linux)
Date: Mon, 06 Jul 2026 10:39:12 +0000
Message-ID: <538938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538938
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

try building thunderbird

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/334240020

### Relevant log output

```console
make[3]: Entering directory '/build/thunderbird-152.0.1/objdir/comm/third_party/rnp/src/rnp'
comm/third_party/rnp/src/rnp/rnp-cli
/nix/store/fiifzpdhz1gsrpq6l4c8wnx20jvn0cv0-clang-wrapper-21.1.8/bin/clang++ -std=gnu++20 -o ../../../../../dist/bin/rnp-cli -gdwarf-4 -gsimple-template-names --start-no-unused-arguments -mllvm=-dwarf-linkage-names=Abstract --end-no-unused-arguments -O2 -fomit-frame-pointer -funwind-tables -Wl,@/build/thunderbird-152.0.1/objdir/comm/third_party/rnp/src/rnp/rnp-cli.list   -flto -Wl,-plugin-opt=-import-instr-limit=10 -Wl,-plugin-opt=-import-hot-multiplier=30 -Wl,--icf=safe -Wl,--build-id=sha1 -Wl,-z,noexecstack -Wl,-z,text -Wl,-z,relro -Wl,-z,now -Wl,-z,nocopyreloc -fuse-ld=lld -fstack-protector-strong -fstack-clash-protection '-Wl,-rpath,$ORIGIN' -Wl,-rpath-link,/build/thunderbird-152.0.1/objdir/dist/bin  ../../../../../build/pure_virtual/libpure_virtual.a -pie ../../../../../dist/bin/librnp.so 
make[3]: Entering directory '/build/thunderbird-152.0.1/objdir/comm/third_party/rnp/src/rnpkeys'
comm/third_party/rnp/src/rnpkeys/rnpkeys
/nix/store/fiifzpdhz1gsrpq6l4c8wnx20jvn0cv0-clang-wrapper-21.1.8/bin/clang++ -std=gnu++20 -o ../../../../../dist/bin/rnpkeys -gdwarf-4 -gsimple-template-names --start-no-unused-arguments -mllvm=-dwarf-linkage-names=Abstract --end-no-unused-arguments -O2 -fomit-frame-pointer -funwind-tables -Wl,@/build/thunderbird-152.0.1/objdir/comm/third_party/rnp/src/rnpkeys/rnpkeys.list   -flto -Wl,-plugin-opt=-import-instr-limit=10 -Wl,-plugin-opt=-import-hot-multiplier=30 -Wl,--icf=safe -Wl,--build-id=sha1 -Wl,-z,noexecstack -Wl,-z,text -Wl,-z,relro -Wl,-z,now -Wl,-z,nocopyreloc -fuse-ld=lld -fstack-protector-strong -fstack-clash-protection '-Wl,-rpath,$ORIGIN' -Wl,-rpath-link,/build/thunderbird-152.0.1/objdir/dist/bin  ../../../../../build/pure_virtual/libpure_virtual.a -pie ../../../../../dist/bin/librnp.so 
clang++: warning: argument unused during compilation: '-Wa,--compress-debug-sections' [-Wunused-command-line-argument]
clang++: warning: argument unused during compilation: '-Wa,--compress-debug-sections' [-Wunused-command-line-argument]
/build/mozbuild/srcdirs/thunderbird-152.0.1-deda270cc7c9/_virtualenvs/build/bin/python -m mozbuild.action.check_binary ../../../../../dist/bin/rnp-cli
make[3]: Leaving directory '/build/thunderbird-152.0.1/objdir/comm/third_party/rnp/src/rnp'
/build/mozbuild/srcdirs/thunderbird-152.0.1-deda270cc7c9/_virtualenvs/build/bin/python -m mozbuild.action.check_binary ../../../../../dist/bin/rnpkeys
make[3]: Leaving directory '/build/thunderbird-152.0.1/objdir/comm/third_party/rnp/src/rnpkeys'
```

### Additional context

times out, nothing important in the logs I believe

`x86_64-linux` built successfully in hydra

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 7.0.10, NixOS, 26.11 (Zokor), 26.11.20260626.e73de5b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/wgvvbx14rkkisi3r2zbgfh50c263wii4-source`

### Notify maintainers

@lovesegfault 
@nbp 
@vcunat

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
GitHub: https://github.com/NixOS/nixpkgs/issues/538938
