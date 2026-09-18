From: "cvengler" <cvengler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libresprite
Date: Fri, 18 Sep 2026 07:58:27 +0000
Message-ID: <564475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564475
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`nix build .#libresprite` on macOS using a32edd7654519351e48e80372a928df336394670 fails to build.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/kynfrrlm0q2bclb07ggc337k9n3fjsah-libresprite-1.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/vxz3cxhda1n94hknrw8177chanbn42y1-libresprite-1.2
       Last 25 log lines:
       > -- Installing: /nix/store/vxz3cxhda1n94hknrw8177chanbn42y1-libresprite-1.2/share/libresprite/data/palettes/nes.gpl
       > -- Installing: /nix/store/vxz3cxhda1n94hknrw8177chanbn42y1-libresprite-1.2/share/libresprite/data/palettes/commodore-plus4.gpl
       > -- Installing: /nix/store/vxz3cxhda1n94hknrw8177chanbn42y1-libresprite-1.2/share/libresprite/data/palettes/db16.gpl
       > -- Installing: /nix/store/vxz3cxhda1n94hknrw8177chanbn42y1-libresprite-1.2/share/libresprite/data/palettes/atari2600-pal.gpl
       > -- Installing: /nix/store/vxz3cxhda1n94hknrw8177chanbn42y1-libresprite-1.2/share/libresprite/data/palettes/a64.gpl
       > -- Installing: /nix/store/vxz3cxhda1n94hknrw8177chanbn42y1-libresprite-1.2/share/libresprite/data/palettes/psygnork.gpl
       > -- Installing: /nix/store/vxz3cxhda1n94hknrw8177chanbn42y1-libresprite-1.2/share/libresprite/data/palettes/vga-13h.gpl
       > -- Installing: /nix/store/vxz3cxhda1n94hknrw8177chanbn42y1-libresprite-1.2/share/libresprite/data/palettes/commodore-vic20.gpl
       > -- Installing: /nix/store/vxz3cxhda1n94hknrw8177chanbn42y1-libresprite-1.2/share/libresprite/data/palettes/eroge-copper.gpl
       > -- Installing: /nix/store/vxz3cxhda1n94hknrw8177chanbn42y1-libresprite-1.2/share/libresprite/data/palettes/win16.gpl
       > -- Installing: /nix/store/vxz3cxhda1n94hknrw8177chanbn42y1-libresprite-1.2/share/libresprite/data/palettes/atari2600-ntsc.gpl
       > -- Installing: /nix/store/vxz3cxhda1n94hknrw8177chanbn42y1-libresprite-1.2/share/libresprite/data/palettes/db32.gpl
       > -- Installing: /nix/store/vxz3cxhda1n94hknrw8177chanbn42y1-libresprite-1.2/share/libresprite/data/palettes/google-ui.gpl
       > -- Installing: /nix/store/vxz3cxhda1n94hknrw8177chanbn42y1-libresprite-1.2/share/libresprite/data/palettes/arne16.gpl
       > -- Installing: /nix/store/vxz3cxhda1n94hknrw8177chanbn42y1-libresprite-1.2/share/libresprite/data/palettes/aap-16.gpl
       > -- Installing: /nix/store/vxz3cxhda1n94hknrw8177chanbn42y1-libresprite-1.2/share/libresprite/data/palettes/gameboy-color-type1.gpl
       > -- Installing: /nix/store/vxz3cxhda1n94hknrw8177chanbn42y1-libresprite-1.2/share/libresprite/data/palettes/aap-64.gpl
       > -- Installing: /nix/store/vxz3cxhda1n94hknrw8177chanbn42y1-libresprite-1.2/share/libresprite/data/palettes/arne-paldac.gpl
       > -- Installing: /nix/store/vxz3cxhda1n94hknrw8177chanbn42y1-libresprite-1.2/share/libresprite/data/palettes/pico-8.gpl
       > -- Installing: /nix/store/vxz3cxhda1n94hknrw8177chanbn42y1-libresprite-1.2/share/libresprite/data/palettes/smile-basic.gpl
       > -- Installing: /nix/store/vxz3cxhda1n94hknrw8177chanbn42y1-libresprite-1.2/share/libresprite/data/palettes/gameboy.gpl
       > -- Installing: /nix/store/vxz3cxhda1n94hknrw8177chanbn42y1-libresprite-1.2/share/libresprite/data/palettes/jmp.gpl
       > -- Installing: /nix/store/vxz3cxhda1n94hknrw8177chanbn42y1-libresprite-1.2/share/libresprite/data/palettes/cg-arne.gpl
       > -- Installing: /nix/store/vxz3cxhda1n94hknrw8177chanbn42y1-libresprite-1.2/share/libresprite/data/palettes/nes-ntsc.gpl
       > substitute(): ERROR: file '/nix/store/vxz3cxhda1n94hknrw8177chanbn42y1-libresprite-1.2/share/thumbnailers/libresprite.thumbnailer' does not exist
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.6.0, macOS 26.6.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.21.8) 2.34.8`
 - nixpkgs: `/nix/store/byjzdjpvrh042l85fmnvrd3c9hlqaygf-source`

### Notify maintainers

@fgaz 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/564475
