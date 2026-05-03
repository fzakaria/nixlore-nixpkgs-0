From: "SeeDborg" <SeeDborg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenBoard : QT bug
Date: Sun, 03 May 2026 10:13:16 +0000
Message-ID: <516071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516071
X-GitHub-Login: SeeDborg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

When I launch OpenBoard I have these errors :

qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols
QtWebEngine translations in  "fr"  are not available or could not be loaded
GBM is not supported with the current configuration. Fallback to Vulkan rendering in Chromium.

### Steps to reproduce

Add pkgs.openboard or pkgs-unstable.openboard to the nix config file.
Launch "openboard" via the terminal.

### Expected behaviour

Launch OpenBoard.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.25, GLF-OS, 25.11 (Xantusia), 25.11.20260429.755f5aa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - nixpkgs: `/nix/store/fm3z9r7r90yh8l7ai6cn6gsrp6h27ira-source`

### Notify maintainers

@atinba
@fufexan 


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/516071
