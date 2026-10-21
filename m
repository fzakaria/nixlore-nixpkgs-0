From: "Anseryde" <Anseryde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gearlever-3.4.7
Date: Wed, 21 Oct 2026 16:23:39 +0000
Message-ID: <576910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576910
X-GitHub-Login: Anseryde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

try to build it

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/350019142

### Relevant log output
```console
building the system configuration...
error: Cannot build '/nix/store/58d3g4vhh2m7nhhr7l96kfzr6gpvi4zs-gearlever-3.4.7.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/riksf6x8vpzhra0zsfs0qrfr576b716l-gearlever-3.4.7
       Last 25 log lines:
       > Installing /build/source/build/src/gearlever to /nix/store/riksf6x8vpzhra0zsfs0qrfr576b716l-gearlever-3.4.7/bin
       > Running custom install script '/nix/store/sdywqhfily8324mqijjs03hhqrz5vjkz-glib-2.88.3-dev/bin/glib-compile-schemas /nix/store/riksf6x8vpzhra0zsfs0qrfr576b716l-gearlever-3.4.7/share/glib-2.0/schemas'
       > Running custom install script '/nix/store/98zpq1mj2hrmh6ymd044i7y9whzxll5a-gtk4-4.22.4/bin/gtk4-update-icon-cache -q -t -f /nix/store/riksf6x8vpzhra0zsfs0qrfr576b716l-gearlever-3.4.7/share/icons/hicolor'
       > Running custom install script '/nix/store/2yk15wvidbavx4317k5rvnpgzfklxqlx-desktop-file-utils-0.28/bin/update-desktop-database -q /nix/store/riksf6x8vpzhra0zsfs0qrfr576b716l-gearlever-3.4.7/share/applications'
       > Running custom install script '/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14 /build/source/build-aux/meson/postinstall.py'
       > Updating icon cache...
       > Updating desktop database...
       > Compiling GSettings schemas...
       > Running phase: gappsWrapperArgsHook
       > Running phase: dropIconThemeCache
       > Removing /nix/store/riksf6x8vpzhra0zsfs0qrfr576b716l-gearlever-3.4.7/share/icons/hicolor/icon-theme.cache
       > Running phase: mimeinfoPreFixupPhase
       > Running phase: dropIconThemeCache
       > Running phase: dropIconThemeCache
       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/riksf6x8vpzhra0zsfs0qrfr576b716l-gearlever-3.4.7
       > shrinking /nix/store/riksf6x8vpzhra0zsfs0qrfr576b716l-gearlever-3.4.7/share/gearlever/gearlever/assets/demo.AppImage
       > checking for references to /build/ in /nix/store/riksf6x8vpzhra0zsfs0qrfr576b716l-gearlever-3.4.7...
       > patching script interpreter paths in /nix/store/riksf6x8vpzhra0zsfs0qrfr576b716l-gearlever-3.4.7
       > stripping (with command strip and flags -S -p) in /nix/store/riksf6x8vpzhra0zsfs0qrfr576b716l-gearlever-3.4.7/bin
       > Rewriting #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3 to #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8
       > wrapping `/nix/store/riksf6x8vpzhra0zsfs0qrfr576b716l-gearlever-3.4.7/bin/gearlever'...
       > <stdin>: In function ‘main’:
       > <stdin>:62:6: error: #error makeCWrapper: Unknown argument ${gappsWrapperArgs[@]}
       > <stdin>:63:6: error: #error makeCWrapper: Unknown argument --prefix PATH : /nix/store/3dl20ncpnlxr3ls3235smsg5ln849a1d-file-5.48/bin:/nix/store/90s57svwlkmix0pyd5wmz21ml95pzy2r-7zz-26.04/bin:/nix/store/bxaddvz98rw7pn24gcrjix69q6np2gq8-which-2.25/bin:/nix/store/siwnpkzg5hqnwg2i2g2msjg7f0m0d7km-appimage-run-0/bin:/nix/store/2yk15wvidbavx4317k5rvnpgzfklxqlx-desktop-file-utils-0.28/bin:/nix/store/ng1lsxpjllx5fw5s67yln65yikfmdl56-gtk4-4.22.4-dev/bin:/nix/store/0a584d1b9csvk900bdg4pf7vzkx1v7jl-binutils-wrapper-2.46/bin:/nix/store/zgp5zdzv2dns0z6zdshxqabg9kaqxghb-libnotify-0.8.8/bin:/nix/store/ikwswpy7kywh05p4a9w9f83lwld8c7si-dwarfs-0.15.8/bin:/nix/store/986sr0g2d92gsnrjn0kvb6gnxfmw8srg-squashfs-tools-4.7.5/bin
       For full logs, run:
         nix log /nix/store/58d3g4vhh2m7nhhr7l96kfzr6gpvi4zs-gearlever-3.4.7.drv
```
### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.8, NixOS, 26.11 (Zokor), 26.11.20261001.c59305b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/fd5qgysvbfx27wj651swlr899w6jnbwd-source`

### Notify maintainers

@Aleksanaa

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
GitHub: https://github.com/NixOS/nixpkgs/issues/576910
