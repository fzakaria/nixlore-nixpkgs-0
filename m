From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: wayqt
Date: Thu, 30 Oct 2025 14:40:03 +0000
Message-ID: <457004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457004
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Try to update nixpkgs in my system flake and build the new system.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/310730737

### Relevant log output

```console
Detecting Qt6 tools
Run-time dependency qt6 (modules: Core) found: YES 6.10.0 (pkg-config)
Program /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/bin/uic found: NO
Program /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/libexec/uic found: YES 6.10.0 6.10.0 (/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/libexec/uic)
Program /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/bin/qmltyperegistrar found: NO
Program /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/libexec/qmltyperegistrar found: NO
Program qmltyperegistrar6 found: NO
Program qmltyperegistrar-qt6 found: NO
Program qmltyperegistrar found: NO
Program /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/bin/lrelease found: NO
Program /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/libexec/lrelease found: NO
Program lrelease6 found: NO
Program lrelease-qt6 found: NO
Program lrelease found: NO
Program /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/bin/rcc found: NO
Program /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/libexec/rcc found: YES 6.10.0 6.10.0 (/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/libexec/rcc)
Program /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/bin/qmlcachegen found: NO
Program /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/libexec/qmlcachegen found: NO
Program qmlcachegen6 found: NO
Program qmlcachegen-qt6 found: NO
Program qmlcachegen found: NO
Program /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/bin/moc found: NO
Program /nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/libexec/moc found: YES 6.10.0 6.10.0 (/nix/store/r7wdw4nkkjii690wwnzkgj68cg4shh2v-qtbase-6.10.0/libexec/moc)

meson.build:126:8: ERROR: Include dir /nix/store/pkr8v6abdl7y49jw2z2i0w95zzdbsqar-qtwayland-6.10.0/include/QtWaylandGlobal/6.10.0 does not exist.
```

### Additional context

This is breaking KDE

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.3-cachyos, NixOS, 25.11 (Xantusia), 25.11.20251019.5e2a59a`

### Notify maintainers

- @wineee 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/457004
