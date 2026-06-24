From: "thongor77" <thongor77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Calamares-nixos: Mismatch between keyboard layout setting and keyboard layout in the ongoing installation procedure
Date: Wed, 24 Jun 2026 08:48:33 +0000
Message-ID: <534858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534858
X-GitHub-Login: thongor77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

- NixOS version: 26.05
- ISO used: nixos-graphical-26.05.1550.bd0ff2d3eac2-x86_64-linux.iso
- Selected layout: fr (French)
- Expected behavior: AltGr+0 → @
- Observed behavior: incorrect character
- Persistence: confirmed across 3 successive versions

### Steps to reproduce

keep american english as language,
setup location to Paris (Europe)
change keyboard layout to French default



### Expected behaviour

try :AltGr+0   result should be @


### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: '"x86_64-linux"'
- host os: 'Linux 6.18.34, NixOS , 26.05 (Yarara), 26.05.1550.bd0ff2d3eac2/nixos
- multi-user?: 'yes'
- - sandbook: 'yes'
- - -version: 'nix-env (Nix) 2.34.7'
- -  nixpkgs: '/nix/store/25495f3ync6jjqi(yfsi1qwiq1fqjmgb-nixos-26-05.1550.bd0ff2d3eac2/nixos'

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
GitHub: https://github.com/NixOS/nixpkgs/issues/534858
