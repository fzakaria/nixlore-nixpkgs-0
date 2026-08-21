From: "DanPartelly" <DanPartelly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: llvmPackages_20.mlir llvmPackages_19.mlir llvmPackages_18.mlir
Date: Fri, 21 Aug 2026 12:14:12 +0000
Message-ID: <555041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/555041
X-GitHub-Login: DanPartelly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

llvmPackages_20.mlir llvmPackages_19.mlir llvmPackages_18.mlir  are broken and cannot be built. 19/20 are still used by software in the wild. (patch failure)

### Steps to reproduce

nix build nixpkgs#llvmPackages_20.mlir 
nix build nixpkgs#llvmPackages_19.mlir 
nix build nixpkgs#llvmPackages_18.mlir 



### Expected behaviour

llvmPackages_20.mlir llvmPackages_19.mlir llvmPackages_18.mlir  should build. 

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.8-arch1-3, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.22.1) 2.35.2`
 - nixpkgs: `/nix/store/xk2kl6xaj4dp0rdnk6p32nrwhkxmi7vp-source`



### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/555041
