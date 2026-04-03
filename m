From: "timholl" <timholl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/networkd: Typo in option description
Date: Fri, 03 Apr 2026 21:59:02 +0000
Message-ID: <506418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506418
X-GitHub-Login: timholl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The description of option `systemd.network.networks.<name>.enable` [states](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/system/boot/networkd.nix#L1934)

> Whether to manage network configuration using systemd-network.
>
> This also enables `systemd.networkd.enable`.

However, `systemd.networkd.enable` does not exist, it should be `systemd.network.enable`.

### Steps to reproduce

Read option description, look up referred option, does not exist.

### Expected behaviour

The referenced option is `systemd.network.enable`.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.78, NixOS, 25.11 (Xantusia), 25.11.20260401.bcd464c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/4fs75lk37ssknyq7m39hals581izzd3i-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/506418
