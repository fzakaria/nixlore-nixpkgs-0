From: "barsikus007" <barsikus007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wineWowPackages.unstableFull: wrong mainProgram
Date: Tue, 13 Jan 2026 16:46:48 +0000
Message-ID: <479743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479743
X-GitHub-Login: barsikus007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

```shell
nix-repl> lib.getExe pkgs.wineWowPackages.unstableFull
"/nix/store/mdqla4h23aqwqllgq9njy6k86x90w47c-wine-wow-10.18/bin/wine64"

:) ls /nix/store/mdqla4h23aqwqllgq9njy6k86x90w47c-wine-wow-10.18/bin/wine*
/nix/store/mdqla4h23aqwqllgq9njy6k86x90w47c-wine-wow-10.18/bin/wine
/nix/store/mdqla4h23aqwqllgq9njy6k86x90w47c-wine-wow-10.18/bin/wineboot
/nix/store/mdqla4h23aqwqllgq9njy6k86x90w47c-wine-wow-10.18/bin/winebuild
/nix/store/mdqla4h23aqwqllgq9njy6k86x90w47c-wine-wow-10.18/bin/winecfg
/nix/store/mdqla4h23aqwqllgq9njy6k86x90w47c-wine-wow-10.18/bin/wineconsole
/nix/store/mdqla4h23aqwqllgq9njy6k86x90w47c-wine-wow-10.18/bin/winecpp
/nix/store/mdqla4h23aqwqllgq9njy6k86x90w47c-wine-wow-10.18/bin/winedbg
/nix/store/mdqla4h23aqwqllgq9njy6k86x90w47c-wine-wow-10.18/bin/winedump
/nix/store/mdqla4h23aqwqllgq9njy6k86x90w47c-wine-wow-10.18/bin/winefile
/nix/store/mdqla4h23aqwqllgq9njy6k86x90w47c-wine-wow-10.18/bin/wineg++
/nix/store/mdqla4h23aqwqllgq9njy6k86x90w47c-wine-wow-10.18/bin/winegcc
/nix/store/mdqla4h23aqwqllgq9njy6k86x90w47c-wine-wow-10.18/bin/winemaker
/nix/store/mdqla4h23aqwqllgq9njy6k86x90w47c-wine-wow-10.18/bin/winemine
/nix/store/mdqla4h23aqwqllgq9njy6k86x90w47c-wine-wow-10.18/bin/winepath
/nix/store/mdqla4h23aqwqllgq9njy6k86x90w47c-wine-wow-10.18/bin/wineserver
```

so, no wine64 file here

### Steps to reproduce

tried to open `wineWowPackages.unstableFull.meta.mainProgram` executable

### Expected behaviour

got `No such file or directory`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

there IS wine64 executable in wineWowPackages.base package

link to line in source code:
https://github.com/NixOS/nixpkgs/blob/4b343943a319b75653eb09935d54ac2b3812264d/pkgs/applications/emulators/wine/packages.nix#L91

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2-zen2, NixOS, 26.05 (Yarara), 26.05.20251228.c0b0e0f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/xzl5dhddgjxp2p18h5qpkhvlkp8128j1-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/479743
