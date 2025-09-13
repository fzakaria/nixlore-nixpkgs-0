From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.ncclient: 0.7.0
Date: Sat, 13 Sep 2025 22:47:16 +0000
Message-ID: <442760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442760
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- nixpkgs/master

### Steps to reproduce

build from nixpkgs/master

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: hash mismatch in fixed-output derivation '/nix/store/lbc9qlbvfzbf0dq1anxy9j2v3lg9zv08-source.drv':
specified: sha256-GSa7UkBwbwggFqwNFTg2KNqGV5412EE41ma/dzPIEuU=
got: sha256-vSX+9nTl4r6vnP/vmavdmdChzOC8P2G093/DQNMQwS4=
note: keeping build directory '/tmp/nix-build-source.drv-0/build'
error: 1 dependencies of derivation '/nix/store/jyxvgrwcrmffnd78q8zxahfqmif25759-python3.13-ncclient-0.7.0.drv' failed to build
building '/nix/store/pc47glz537njhkxcxmkn7hndsyj3vyny-unit-generate-shutdown-ramfs.service.drv'...
building '/nix/store/akbfil0xwm0mwv5l4hb4nywh8wbskddg-yc.drv'...
building '/nix/store/47h2h80675bz90m7wsyx9dh0d9cnasic-yandex-cloud-0.163.0.drv'...
error: 1 dependencies of derivation '/nix/store/pl5f871j77g68iy2b2pgkdbg4hl2bk6l-python3.13-ansible-11.9.0.drv' failed to build
```

### Additional context

build failed after https://github.com/NixOS/nixpkgs/pull/440591
hash mismatch:
specified: sha256-GSa7UkBwbwggFqwNFTg2KNqGV5412EE41ma/dzPIEuU=
got: sha256-vSX+9nTl4r6vnP/vmavdmdChzOC8P2G093/DQNMQwS4=

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.5, NixOS, 25.11 (Xantusia), 25.11.20250913.432d84f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/3g7cjwlfisqlfdggqhb0sfgpr9ccb3c6-source`

### Notify maintainers

@pyrox0 @xnaveira @SandaruKasa 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/442760
