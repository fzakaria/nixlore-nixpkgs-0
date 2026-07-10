From: "VitorCBSB" <VitorCBSB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: musescore
Date: Fri, 10 Jul 2026 20:44:57 +0000
Message-ID: <540499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540499
X-GitHub-Login: VitorCBSB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`nix build github:NixOS/nixpkgs/nixos-unstable#musescore`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/336948673

### Relevant log output
```console
error: Cannot build '/nix/store/rjq7js1wpvig0kdjimjxmpgs7vw94qa7-musescore-4.7.3.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/465spj2j3622bn65a15ybmdrvmrb348d-musescore-4.7.3
       Last 25 log lines:
       > -- Installing: /nix/store/465spj2j3622bn65a15ybmdrvmrb348d-musescore-4.7.3/share/mscore-4.7/tables/zu-za-g1.utb
       > -- Installing: /nix/store/465spj2j3622bn65a15ybmdrvmrb348d-musescore-4.7.3/share/mscore-4.7/tables/zu-za-g2.ctb
       > -- Installing: /nix/store/465spj2j3622bn65a15ybmdrvmrb348d-musescore-4.7.3/bin/mscore
       > -- Set non-toolchain portion of runtime path of "/nix/store/465spj2j3622bn65a15ybmdrvmrb348d-musescore-4.7.3/bin/mscore" to "/nix/store/bmxdr74jgv4z0bkkzjhkbmdpy9y3yvvw-qtbase-6.11.1/lib"
       > -- Creating symlink /nix/store/465spj2j3622bn65a15ybmdrvmrb348d-musescore-4.7.3/bin/musescore -> /nix/store/465spj2j3622bn65a15ybmdrvmrb348d-musescore-4.7.3/bin/mscore
       > -- Installing: /nix/store/465spj2j3622bn65a15ybmdrvmrb348d-musescore-4.7.3/share/applications/org.musescore.MuseScore.desktop
       > -- Installing: /nix/store/465spj2j3622bn65a15ybmdrvmrb348d-musescore-4.7.3/share/metainfo/org.musescore.MuseScore.appdata.xml
       > -- Installing: /nix/store/465spj2j3622bn65a15ybmdrvmrb348d-musescore-4.7.3/share/man/man1/mscore.1.gz
       > -- Creating symlink /nix/store/465spj2j3622bn65a15ybmdrvmrb348d-musescore-4.7.3/share/man/man1/musescore.1.gz -> /nix/store/465spj2j3622bn65a15ybmdrvmrb348d-musescore-4.7.3/share/man/man1/mscore.1.gz
       > -- Installing: /nix/store/465spj2j3622bn65a15ybmdrvmrb348d-musescore-4.7.3/share/mime/packages/musescore.xml
       > Running phase: qtOwnPathsHook
       > Running phase: gappsWrapperArgsHook
       > Running phase: dropIconThemeCache
       > Running phase: dropIconThemeCache
       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/465spj2j3622bn65a15ybmdrvmrb348d-musescore-4.7.3
       > shrinking /nix/store/465spj2j3622bn65a15ybmdrvmrb348d-musescore-4.7.3/bin/mscore
       > checking for references to /build/ in /nix/store/465spj2j3622bn65a15ybmdrvmrb348d-musescore-4.7.3...
       > gzipping man pages under /nix/store/465spj2j3622bn65a15ybmdrvmrb348d-musescore-4.7.3/share/man/
       > patching script interpreter paths in /nix/store/465spj2j3622bn65a15ybmdrvmrb348d-musescore-4.7.3
       > stripping (with command strip and flags -S -p) in  /nix/store/465spj2j3622bn65a15ybmdrvmrb348d-musescore-4.7.3/bin
       > <stdin>: In function 'main':
       > <stdin>:60:6: error: #error makeCWrapper: Unknown argument --prefix LD_LIBRARY_PATH : /nix/store/balx6s8vqjn4gv99xjd1smmgc2mf0ig7-libjack2-1.9.22/lib
       > <stdin>:61:6: error: #error makeCWrapper: Unknown argument --set ALSA_PLUGIN_DIR /nix/store/jyml9nkqmcnjlcq9hgxfmimr32bwliyd-alsa-plugins-1.2.12/lib/alsa-lib
       > <stdin>:62:6: error: #error makeCWrapper: Unknown argument --set-default QT_QPA_PLATFORM xcb
       For full logs, run:
         nix log /nix/store/rjq7js1wpvig0kdjimjxmpgs7vw94qa7-musescore-4.7.3.drv
```
### Additional context

_No response_

### System metadata

this path will be fetched (1.7 KiB download, 4.2 KiB unpacked):
  /nix/store/1q4rb6i9cw50mfsr08mbv8mfxc98ndws-nix-info
copying path '/nix/store/1q4rb6i9cw50mfsr08mbv8mfxc98ndws-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.3, NixOS, 26.11 (Zokor), 26.11.20260708.0bb7ec5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/jwmz7m1cnrwcg8x6nndy2k3sa63x9sbr-nixpkgs/nixpkgs`

### Notify maintainers

@vandenoever @doronbehar @sarunint
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/540499
