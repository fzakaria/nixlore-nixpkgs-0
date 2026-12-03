From: "WilliamSiemons" <WilliamSiemons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Euro-Office Desktop Editors: missing aarch64-linux (ARM64) support in NixOS 26.11
Date: Thu, 03 Dec 2026 17:39:54 +0000
Message-ID: <597133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597133
X-GitHub-Login: WilliamSiemons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

Euro-Office Desktop Editors cannot be installed on NixOS 26.11 running on ARM64 (aarch64-linux).
Although upstream provides native Linux ARM64 binaries, the NixOS package only supports x86_64-linux.
Is there a technical reason for this limitation, and are there plans to add ARM64 support to NixOS 26.11?

My environment: NixOS 26.11 running in Parallels Desktop on Apple Silicon.

### Steps to reproduce

1. Install NixOS 26.11 on an ARM64 system.
2. Attempt to install the euro-office-desktopeditors package.
3. Installation fails because the package does not support aarch64-linux.

### Minimal reproducer

```nix

```

### Expected behaviour

Native ARM64 support for Euro-Office on NixOS 26.11.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

https://github.com/Euro-Office/DesktopEditors/releases

### System metadata

- system: `"aarch64-linux"`
- host os: `Linux 6.18.66, NixOS, 26.11 (Zokor), 26.11.838.ddb397fda8b2`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.35.6`
- channels(root): `"nixos-26.11"`
- nixpkgs: `/nix/store/p7wlmk99il370jvj5iy1v7m4b6ynl3y0-nixos-26.11/nixos`

### Notify maintainers


@onny 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/597133
