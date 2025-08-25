From: "EliRibble" <EliRibble@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/trilium: No way to specify several trilium configuration options
Date: Mon, 25 Aug 2025 15:48:39 +0000
Message-ID: <436808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436808
X-GitHub-Login: EliRibble
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Trilium includes [many options in the sample config](https://github.com/TriliumNext/Trilium/blob/main/apps/server/src/assets/config-sample.ini). Currently the trilium module only supports a limited number of configuration options, with no ability to add arbitrary configuration.

This bug is for moving to the structural settings pattern from [RFC 0042](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md#part-2-balancing-module-option-count) for configuring Trilium.

### Steps to reproduce

None, really, you just can't configure things like `trustedReverseProxy` unless you configure outside the module.

### Expected behaviour

Settings should go inside a settings object that is extensible and serialize.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.35, NixOS, 25.05 (Warbler), 25.05.20250629.b43c397`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/j95fcik6rzsydwips4m89dmlvfj9hg9y-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/436808
