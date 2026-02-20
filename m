From: "Leha44581" <Leha44581@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: desktop-file-utils: desktop entry files fail to install
Date: Fri, 20 Feb 2026 18:54:30 +0000
Message-ID: <492552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492552
X-GitHub-Login: Leha44581
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Program tries to save the desktop file under it's `/nix/store` directory

### Steps to reproduce

Get or find a desktop entry file, run `desktop-file-install` on it

### Expected behaviour

Should be saved elsewhere, like ~/.local/share/applications/

### Screenshots

_No response_

### Relevant log output

```console
❯ desktop-file-install result/share/applications/cubyz.desktop
Error on file "result/share/applications/cubyz.desktop": Failed to create file “/nix/store/5xcak284rxfy79wblfbri0kanrzcz7g3-desktop-file-utils-0.28/share/applications/cubyz.desktop.3QAZK3”: No such file or directory
```

### Additional context

_No response_

### System metadata

fetching path input 'path:/nix/store/mkclb2h4khircsldp4ijyx3p8g6xpwqd-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.9-zen1, NixOS, 25.11 (Xantusia), 25.11.20260216.fa56d7d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/leha44581/.config/nix/nix.conf:/nix/store/a6y11wc5m2cfkbrkww5w39n0j9sirlsi-plasma-workspace-6.5.5/etc/xdg/nix/nix.conf:/nix/store/mfpvc87bhligczyhs57wh44bnwcz53qy-kglobalacceld-6.5.5/etc/xdg/nix/nix.conf:/nix/store/zw1ljqixfa5fdlzbh14mf6q2hi9g2p4i-baloo-6.20.0/etc/xdg/nix/nix.conf:/home/leha44581/.config/kdedefaults/nix/nix.conf:/nix/store/a6y11wc5m2cfkbrkww5w39n0j9sirlsi-plasma-workspace-6.5.5/etc/xdg/nix/nix.conf:/nix/store/mfpvc87bhligczyhs57wh44bnwcz53qy-kglobalacceld-6.5.5/etc/xdg/nix/nix.conf:/nix/store/zw1ljqixfa5fdlzbh14mf6q2hi9g2p4i-baloo-6.20.0/etc/xdg/nix/nix.conf:/home/leha44581/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/leha44581/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/leha44581/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/leha44581/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/leha44581/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/02h40bs0qvrc86mbjnflc9jh9dsica8s-lix-2.93.3/share`
 - nixpkgs: `/nix/store/mkclb2h4khircsldp4ijyx3p8g6xpwqd-source`


### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/492552
