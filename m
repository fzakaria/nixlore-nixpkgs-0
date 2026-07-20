From: "jonathan-dd" <jonathan-dd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/ly: Ly display manager KMSCON support missing in nixos
Date: Mon, 20 Jul 2026 09:01:19 +0000
Message-ID: <543770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543770
X-GitHub-Login: jonathan-dd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

The LY display manager has supported 256 color mode since 1.4.0. To make use of that feature, LY needs to run inside KMSCON instead of the normal tty. When not using specifically the NixOS version of the package, you can just enable ly-kmsconvt@.service and disable the normal ly@.service. But in the Nix package, there is no option to enable this behavior

### Steps to reproduce

1. Add services.displayManager.ly.enable = true; and services.kmscon.enable = true; to your config
2. Realise there is no option to make ly use kmscon in the nix package

### Expected behaviour

An option like services.displayManager.ly.useKmscon 

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.05 (Yarara), 26.05.5449.293d6abedf04`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/5fwsm24383nffvwnl52qyyswybkiny82-nixos-26.05/nixos`

### Notify maintainers

@zacharyarnaise

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/543770
