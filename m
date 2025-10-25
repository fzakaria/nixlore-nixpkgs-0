From: "cronyakatsuki" <cronyakatsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [kernel] 6.17.3: using kernel 6.17.3 makes my system gradually slowdown/freeze over time
Date: Sat, 25 Oct 2025 17:56:14 +0000
Message-ID: <455594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455594
X-GitHub-Login: cronyakatsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Using the kernel version 6.17.3 my system will slowly overtime start becoming unresponsive/freeze. Even while rebooting the reboot process would take much longer than before.

Reverting to using the lts kernel the issue doesn't exist, this happens with both the linuxPackages_latest and cachy os kernel using chaotic-nyx flake.

### Steps to reproduce

- Use latest kernel package
- Rebuilt your derivation with it and reboot
- Try doing something cpu heavier like rebuilding a nixos derivation
- Enjoy your system freezing, neovim taking ages to quit, ....

### Expected behaviour

System keeps running normally over time.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

This started happening after updating my flake inputs yesterday.

My system specs are 32gb ddr4 ram, intel core i5 14400f and geforce rtx 5060ti 16gb.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.53, NixOS, 25.11 (Xantusia), 25.11.20251019.5e2a59a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/7agp54mgffm9m1wc1kgmkm37pvy18qhf-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/455594
