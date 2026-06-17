From: "Kisakay" <Kisakay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: github-desktop: git: 'remote-https' is not a git command.
Date: Wed, 17 Jun 2026 07:28:54 +0000
Message-ID: <532563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532563
X-GitHub-Login: Kisakay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Hello, i'm using NixOS 26.05 stable, i cannot use correctly github-desktop:

https://github.com/user-attachments/assets/b16bd35f-9734-44c5-857d-5b6e70d9fe3e

# My actual config
https://github.com/Kisakay/nixos-config

### Steps to reproduce

- Install GitHub-Desktop using the correct package.
- Git Clone a repositories from your user / orgs
- Commiting
- Pushing (ERROR APPEAR THERE)

### Expected behaviour

Pushing the changes to the GitHub.

### Screenshots

_No response_

### Relevant log output
```console
[kisakay@computer:~]$ github-desktop
Gtk-Message: 09:27:20.075: Failed to load module "colorreload-gtk-module"
error: [ui] `git push origin main:main --progress` exited with an unexpected code: 128.
git: 'remote-https' is not a git command. See 'git --help'.
fatal: remote helper 'https' aborted session

error: [ui] `git fetch --progress --prune --recurse-submodules=on-demand origin` exited with an unexpected code: 128.
git: 'remote-https' is not a git command. See 'git --help'.
fatal: remote helper 'https' aborted session
```
### Additional context

_No response_

### System metadata
```nix
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.11 (Zokor), 26.11.20260531.331800d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/3a2vdn5i7vd2wl654xs8nb52jf1v6cbh-source`
```
### Notify maintainers

@dtomvan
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
GitHub: https://github.com/NixOS/nixpkgs/issues/532563
