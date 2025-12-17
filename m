From: "mastermach50" <mastermach50@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/hyprland: Use `start-hyprland` for starting hyprland
Date: Wed, 17 Dec 2025 20:36:29 +0000
Message-ID: <471800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471800
X-GitHub-Login: mastermach50
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

According to the hyprland documentation (https://wiki.hypr.land/Getting-Started/Master-Tutorial/#launching-hyprland) and an error message shown to the user on startup, hyprland should be started using the new `start-hyprland` command instead of the previously used `Hyprland` command.



### Steps to reproduce

1. Enable hyprland with the current nixos option

### Expected behaviour

No warning messages when starting hyprland


### Additional context

Here is a discussion about this on the hyprland repo: https://github.com/hyprwm/Hyprland/discussions/12661.

Simply changing the value of `programs.uwsm.waylandCompositors.hyprland.binPath` to `/run/current-system/sw/bin/start-hyprland` did not completely resolve the issue since doing that causes `XDG_CURRENT_DESKTOP` to be set improperly to `start-hyprland` instead of `Hyprland`, a new warning is shown when starting hyprland.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.0, NixOS, 26.05 (Yarara), 26.05.20251211.2fbfb1d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/3x4zykgw2993df9a4l3dqcl7la79f4hf-source`

### Notify maintainers

@khaneliman @JohnRTitor 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/471800
