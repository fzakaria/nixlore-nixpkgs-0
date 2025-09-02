From: "PommeDeTerre0" <PommeDeTerre0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LycheeSlicer: error while loading shared libraries: libxshmfence.so.1
Date: Tue, 02 Sep 2025 18:09:17 +0000
Message-ID: <439666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439666
X-GitHub-Login: PommeDeTerre0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Right after adding LycheeSlicer to my `configuratiion.nix` and doing a rebuild + reboot the software cannot start with following error message:

```
henmir@nixos ~> LycheeSlicer 
/nix/store/8zvh91xmmarr8ms5lfc0z64yysdhbx4f-LycheeSlicer-7.3.2-extracted/lycheeslicer: error while loading shared libraries: libxshmfence.so.1: cannot open shared object file: No such file or directory
```




### Steps to reproduce

Install LycheeSlicer and try to start it.

### Expected behaviour

LycheeSlicer should start.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.37, NixOS, 25.05 (Warbler), 25.05.806192.10e687235226`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/5dc91x75yx80h489m4jy2l33w0yxg049-nixos-25.05/nixos`


### Notify maintainers

@Tarinaky 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/439666
