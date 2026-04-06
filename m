From: "damccull" <damccull@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: orca-slicer: opening Preferences menu crashes the program
Date: Mon, 06 Apr 2026 03:36:00 +0000
Message-ID: <507162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507162
X-GitHub-Login: damccull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When going to the edit menu -> preferences, the program freezes, crashes, and presents the system crash handler. Error report attached with redacted identifying information.



### Steps to reproduce

1. Open orca-slicer
2. Click edit menu
3. Click preferences

### Expected behaviour

Preferences menu should open.

### Screenshots

_No response_

### Relevant log output

```console
Log output too long for this field. Attached to 'Additional context' field as a file.
```

### Additional context

The flatpak version works fine, though it obviously runs on a different environment.

[orca-slicer-crash.log](https://github.com/user-attachments/files/26493823/orca-slicer-crash.log)

### System metadata

```
fetching path input 'path:/nix/store/xaknai40sz4yyy5658prwrwmfycj4xvm-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.78, NixOS, 26.05 (Yarara), 26.05.20260401.6201e20`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/redacted/.config/nix/nix.conf:/nix/store/z90fna3w52rfrsp66kz2j63f2g82y12z-plasma-workspace-6.6.3/etc/xdg/nix/nix.conf:/nix/store/jiwq3wv6blg0m3djh0q3zm1r9pwwls1j-kglobalacceld-6.6.3/etc/xdg/nix/nix.conf:/nix/store/ljkzqlp40ga335xafy1h3wr4s07ykn91-baloo-6.24.0/etc/xdg/nix/nix.conf:/home/redacted/.config/kdedefaults/nix/nix.conf:/home/redacted/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/redacted/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/redacted/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/redacted/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/redacted/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/yhxr3nnfw197ghny11zj96d2yysdxc6p-lix-2.94.1/share`
 - nixpkgs: `/nix/store/xaknai40sz4yyy5658prwrwmfycj4xvm-source`

```

### Notify maintainers

@zhaofengli @ovlach @pinpox @liberodark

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
GitHub: https://github.com/NixOS/nixpkgs/issues/507162
