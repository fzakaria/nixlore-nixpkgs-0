From: "cethien" <cethien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pokemmo-installer: broken / outdated
Date: Tue, 18 Aug 2026 20:42:46 +0000
Message-ID: <554057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554057
X-GitHub-Login: cethien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

running the app results in this:
```
WARNING: (Error 1) The installation is in a corrupt state.\n\nReverifying the game files.
Trying mirror https://dl.pokemmo.eu
Got updater from https://dl.pokemmo.eu
Updater Verified OK!
Java options were -Xms64M -Xmx128M
Error: Could not find or load main class com.pokeemu.updater.ClientUpdater
Caused by: java.lang.ClassNotFoundException: com.pokeemu.updater.ClientUpdater
Java options were -Xms128M --add-opens java.base/java.lang=ALL-UNNAMED -Dfile.encoding=UTF-8 -Xmx256M
Error: Could not find or load main class com.pokeemu.client.Client
Caused by: java.lang.ClassNotFoundException: com.pokeemu.client.Client
```





### Steps to reproduce

install `pokemmo-launcher` package, run, get error

### Expected behaviour

not that

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

PokeMMO had some changes a while ago which now result in following:
- use flatkpak (works)
- download the zip containing a shell script and exe. doesnt work
```
bash  ./PokeMMO.sh
Could not start dynamically linked executable: bin/linux/x64/PokeMMO
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
```

they have an anticheat aka rolling release so i figure using download with hashes is more problems then its worth, correct me if i am wrong

the last commit on the [upstream repo](https://github.com/coringao/pokemmo-installer) was also 7 years ago, so propably counts as abandoned in that context.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.8, NixOS, 26.05 (Yarara), 26.05.20260812.9f78f44`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/g7zjvyb4yam5yrjkgf3p6z63rmyqjcmj-source`



### Notify maintainers

@kira-bruneau 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/554057
