From: "maikelthedev" <maikelthedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: thelounge: sqlite3 fails to load
Date: Wed, 07 Jan 2026 11:18:23 +0000
Message-ID: <477707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477707
X-GitHub-Login: maikelthedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Either version stable (25.11) and unstable use the same TheLounge version.

Whatever you do when you launch it you get this error
```bash
2026-01-07 11:13:48 [ERROR] Unable to load sqlite3 module. See https://github.com/mapbox/node-sqlite3/wiki/Binaries
```
Which renders storing the conversations on server restart, useless, since it's not using SQLite. That means nothign gets ever stored.

@winterqt @RaitoBezariu

### Steps to reproduce

Install it, launch it manually and see it happening.

### Expected behaviour

conversations are saved

### Screenshots

https://github.com/user-attachments/assets/7dada29e-5641-4804-ba63-2ef6bd40a415

### Relevant log output
```console
sudo thelounge start
2026-01-07 11:13:48 [WARN] You are currently running The Lounge as root. We highly discourage running as root!
2026-01-07 11:13:48 [ERROR] Unable to load sqlite3 module. See https://github.com/mapbox/node-sqlite3/wiki/Binaries
2026-01-07 11:13:48 [INFO] The Lounge v4.4.3 (Node.js 22.21.1 on linux x64)
2026-01-07 11:13:48 [INFO] Configuration file: /var/lib/thelounge/config.js
2026-01-07 11:13:48 [INFO] Available at http://[::]:9000/ in private mode
2026-01-07 11:13:48 [INFO] Package thelounge-plugin-giphy v1.0.2 loaded
2026-01-07 11:13:48 [INFO] There are packages using the experimental plugin API. Be aware that this API is not yet stable and may change in future The Lounge releases.
2026-01-07 11:13:48 [INFO] User maikel loaded
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.59, NixOS, 25.11 (Xantusia), 25.11.3265.3c9db02515ef`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/maikel/.config/nix/nix.conf:/home/maikel/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/maikel/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/maikel/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/maikel/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/zp4ccr3fvndjx0dznjg7yf49xh68bdzw-lix-2.93.3/share`
 - channels(root): `"nixos-25.11, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/477707
