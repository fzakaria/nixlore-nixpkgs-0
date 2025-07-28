From: "kKdH" <kKdH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: picoscope: Unsupported device
Date: Mon, 28 Jul 2025 22:51:26 +0000
Message-ID: <429209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429209
X-GitHub-Login: kKdH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

PicoScope software displays my oscilloscope PicoScope 2000A as unsupported.

PicoScope software and PicoScope 2000A work without any problems on a Ubuntu 24.04.

### Steps to reproduce

Installed picoscope via systempackages.
```
environment.systemPackages = [
  pkgs.picoscope
];
```
Run from terminal (privileged and unprivileged):
```
❯ picoscope
```
### Expected behaviour

PicoScope software should support my oscilloscope and connect to it.

### Screenshots

https://github.com/user-attachments/assets/8f76c633-422a-4a14-b729-7a63f6cdf7f3

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.40, NixOS, 25.11 (Xantusia), 25.11.20250726.17f6bd1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/drmc93qxnzzk5cp3b03ppkk95zw0fanb-source`

### Notify maintainers

@wirew0rm @roelvandijk @Lucus16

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
GitHub: https://github.com/NixOS/nixpkgs/issues/429209
