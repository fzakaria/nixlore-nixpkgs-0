From: "lagerstrom" <lagerstrom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jetbrains.goland: Xwayland does not work correctly, works in 25.05
Date: Wed, 03 Dec 2025 22:51:05 +0000
Message-ID: <467636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467636
X-GitHub-Login: lagerstrom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Just updated my system from nixOS 25.05 to 25.11 and noticed that `jetbrains.goland` does not work properly any more. I am running hyprland and wayland. I am using `Xwayland` for `goland`. After the update goland had for example the wrong cursor. I have set up the environment variables correctly so it worked before the update. 

I am using flakes so added `nixpkgs-warbler.url = "github:NixOS/nixpkgs/nixos-25.05";` to my inputs and installed goland using `Warbler` instead of `Xantusia` and goland works again as intended with Xwayland. 

### Steps to reproduce

Install `jetbrains.goland` and set a different cursor for your system. Then hover your cursor over the goland window and see that it changes back to the default mouse cursor. 

### Expected behaviour

Goland should run correctly in using Xwayland

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.59, NixOS, 25.11 (Xantusia), 25.11.20251130.8bb5646`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/dgp9wmspgm6zhl66f0c81rvg3v7wwbsb-source`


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
GitHub: https://github.com/NixOS/nixpkgs/issues/467636
