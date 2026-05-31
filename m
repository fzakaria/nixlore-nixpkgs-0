From: "hubbaredneck" <hubbaredneck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: winetricks: wine cmd.exe /c echo '%AppData%' returned empty string, error message ""
Date: Sun, 31 May 2026 20:42:54 +0000
Message-ID: <526496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526496
X-GitHub-Login: hubbaredneck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Winetricks seem broken after updateing to nixos 26.05, it just quits, not sure if its a upstream issue due to nixos 26.05 moving to wine 11 or if this is a nixos specific issue:
```
winetricks
Executing cd /nix/store/jz2r7hzs515j34mgb8ikwvwvk7lyji6f-winetricks-20260125/bin
------------------------------------------------------
winetricks latest version check update disabled
------------------------------------------------------
------------------------------------------------------
warning: Unknown file arch of /run/current-system/sw/bin/wine.
------------------------------------------------------
------------------------------------------------------
warning: You are using a 64-bit WINEPREFIX. Note that many verbs only install 32-bit versions of packages. If you encounter problems, please retest in a clean 32-bit WINEPREFIX before reporting a bug.
------------------------------------------------------
------------------------------------------------------
warning: WoW64 type could not be detected.
------------------------------------------------------
------------------------------------------------------
WINEPREFIX INFO:
Drive C: total 0
drwxr-xr-x 1 hubbaredneck users 110 mai   31 22:11 .
drwxr-xr-x 1 hubbaredneck users 126 mai   31 22:14 ..
drwxr-xr-x 1 hubbaredneck users  18 mai   31 22:11 ProgramData
drwxr-xr-x 1 hubbaredneck users 118 mai   31 22:11 Program Files
drwxr-xr-x 1 hubbaredneck users 118 mai   31 22:11 Program Files (x86)
drwxr-xr-x 1 hubbaredneck users  26 mai   31 22:11 users
drwxr-xr-x 1 hubbaredneck users 508 mai   31 22:11 windows

Registry info:
/home/hubbaredneck/.wine/system.reg:#arch=win64
/home/hubbaredneck/.wine/userdef.reg:#arch=win64
/home/hubbaredneck/.wine/user.reg:#arch=win64
------------------------------------------------------
------------------------------------------------------
warning: wine cmd.exe /c echo '%AppData%' returned empty string, error message "" 
------------------------------------------------------
```

I deleted my wine prefix created on nixos 25.11, issue still happens on a new clean wineprefix where winecfg works fine.

### Steps to reproduce

Run winetricks on nixos 26.05

example test: winetricks vcrun2019


### Expected behaviour

Winetricks working

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.05 (Yarara), 26.05.889.b51242d7d436`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/6p1fv0wbwxyc0zhikcim3p7yybf356cz-nixos-26.05/nixos`


### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/526496
