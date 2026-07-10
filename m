From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: telegram-desktop on darwin
Date: Fri, 10 Jul 2026 09:14:59 +0000
Message-ID: <540260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540260
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

on commit 7f9e3032ab1fde97c72fbb78ae8156c8a0c5a849

nix build .#telegram-desktop -L

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/337061828

### Relevant log output

```console
clang++: error: linker command failed with exit code 133 (use -v to see invocation)
ninja: build stopped: subcommand failed.
```

### Additional context

_No response_

### System metadata


this path will be fetched (18.9 KiB download, 60.3 KiB unpacked):
  /nix/store/lf4hpkcii6gxgh6xnvxcb24b8qdkfwg2-stdenv-darwin
copying path '/nix/store/lf4hpkcii6gxgh6xnvxcb24b8qdkfwg2-stdenv-darwin' from 'http://127.0.0.1:5496'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.8`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/15bgl1a6jfshbvw9z37l2g392hh23nl0-source`


### Notify maintainers

@NickCao

materialgram same issue https://hydra.nixos.org/build/336945739  @oluceps @Aleksanaa @stellessia

ask apple-sdk_15 maintainers @emilazy @Samasaur1 @reckenrode @toonn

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
GitHub: https://github.com/NixOS/nixpkgs/issues/540260
