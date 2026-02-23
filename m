From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: joplin-cli: Cannot find module './package.json'
Date: Mon, 23 Feb 2026 22:22:44 +0000
Message-ID: <493469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493469
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Command `joplin version` returns error `Cannot find module './package.json'`.

### Steps to reproduce

Build `joplin-cli` and run `joplin version`.

### Expected behaviour

Prints version.

### Screenshots

_No response_

### Relevant log output

```console
Cannot find module './package.json'
Require stack:
- /nix/store/ypnnrj2zbn1lwcj69p5zjd567rmdz6hz-joplin-cli-3.5.1/lib/packages/app-cli/app/command-version.js
- /nix/store/ypnnrj2zbn1lwcj69p5zjd567rmdz6hz-joplin-cli-3.5.1/lib/packages/app-cli/app/app.js
- /nix/store/ypnnrj2zbn1lwcj69p5zjd567rmdz6hz-joplin-cli-3.5.1/lib/packages/app-cli/app/main.js
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.126, NixOS, 25.11 (Xantusia), 25.11.20260218.6d41bc2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/ulysses/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/ulysses/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/ulysses/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/ulysses/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/ulysses/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/qjr1fm8hzppvjmmhk4slxxpa9iv3djfd-lix-2.94.0/share`
 - nixpkgs: `/nix/store/j04rrzm49kf2cjp4im0qz9zd4x4agbq0-source`

### Notify maintainers

@pyrox0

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
GitHub: https://github.com/NixOS/nixpkgs/issues/493469
