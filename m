From: "chatziko" <chatziko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sfizz: lv2/vst3 plugins no longer available in version 1.2.3
Date: Mon, 18 Aug 2025 06:10:07 +0000
Message-ID: <434654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434654
X-GitHub-Login: chatziko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

sfizz was recently updated to the latest version 1.2.3 in unstable. However, contrary to the previous version 1.2.1, version 1.2.3 does not contain the lv2 and vst3 plugins (it only contains the library).

The reason is that the upstream version 1.2.2 split the plugins into a separate repository [sfizz-ui](https://github.com/sfztools/sfizz-ui) ([changelog](https://github.com/sfztools/sfizz/blob/develop/CHANGELOG.md)). So the nix package should compile the plugins from there.

### Steps to reproduce

- Install sfizz 1.2.3 from unstable.
- Observe that no .lv2/.vst3 files are installed

### Expected behaviour

lv2/vst3 plugins should be included, to be consistent with the previous versions and the package's description.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.41, NixOS, 25.05 (Warbler), 25.05.20250813.3385ca0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/cfzjjbkm6p6whq10ha83dqv6j0ipp8fn-source`

### Notify maintainers

@magnetophon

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
GitHub: https://github.com/NixOS/nixpkgs/issues/434654
