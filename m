From: "andynameistaken" <andynameistaken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: destkopManager.gnome: Wayland composition broken on Thinkpad X230
Date: Sat, 15 Nov 2025 00:37:46 +0000
Message-ID: <461770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461770
X-GitHub-Login: andynameistaken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

## Describe the bug

I've got problem on Thinkpad x230:
- CPU: Intel(R) Core(TM) i5-3210M (4) @ 3.10 GHz
- GPU: Intel 3rd Gen Core processor Graphics Controller @ 1.10 GHz

with Gnome on Wayland compositor

### Steps to reproduce

## Steps To Reproduce
1. Install nixOS 25.05 with GNOME on Thinkpad X230 (swap + hibernate, disk encryption)
2. Have default config or add modesetting / intel GPU drivers (it doesn't change the issue)
3. Run GNOME on Wayland
4. Open file manager
5. Issue:

https://github.com/user-attachments/assets/b5fb3c7c-5e20-4dcd-b61c-df3016703926

Glitched content of window (cursor is also a glitched white rectangle)

### Expected behaviour

Working desktop experience

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.05 (Warbler), 25.05.812676.c2448301fb85`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/s6rj10qf226vbc8cmqfvr7dv9yjh7av0-nixos-25.05.812676.c2448301fb85/nixos`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/461770
