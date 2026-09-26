From: "WildPowerHammer" <WildPowerHammer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/davis: WebDAV breaks davis
Date: Sat, 26 Sep 2026 20:54:00 +0000
Message-ID: <567240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567240
X-GitHub-Login: WildPowerHammer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

By default davis configuration disables WebDAV for no obvious reason, if you enable webdav by setting `config.WEBDAV_ENABLED = lib.mkForce true`, davis stops working and returns "500 Internal Server Error".

### Steps to reproduce

Enable and configure davis
Set `services.davis.config.WEBDAV_ENABLED = lib.mkForce true`

### Expected behaviour

Davis not crashes upon enabling WebDAV or some kind of warning and at least some kind of explanation in module

### Screenshots

https://github.com/user-attachments/assets/9d78f364-e067-4e4d-8339-fd610c1ceb77

### Relevant log output
```console

```
### Additional context

I am not exactly familiar with php, so, i am not sure how to debug this and where to find proper logs

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.11 (Zokor), 26.11.20260920.44a9189`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/digital_dominus/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/digital_dominus/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/digital_dominus/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/digital_dominus/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/cmjj2ss5jschdlmd9x0dgsdb9frrjgzp-lix-2.95.2/share`
 - nixpkgs: `/nix/store/mkp6xi3vnvrllpmc17337m6sci9chm5l-source`

### Notify maintainers

@Ramblurr

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/567240
