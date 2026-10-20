From: "neilg" <neilg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: handbrake
Date: Tue, 20 Oct 2026 10:47:38 +0000
Message-ID: <576333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576333
X-GitHub-Login: neilg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`nix build github:NixOS/nixpkgs/nixos-unstable#handbrake`



### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/350019471

### Relevant log output

```console
> patching file libavcodec/dvdsubdec.c
       > Hunk #6 succeeded at 704 with fuzz 2 (offset 1 line).
       > applying patch /nix/store/rz8hplvrxqz4g0x5r2wl4npb7hh6m04a-source-patched/contrib/ffmpeg/A11-dvdsubdec-add-an-option-to-output-subtitles-with-emp.patch
       > patching file libavcodec/dvdsubdec.c
       > Hunk #3 succeeded at 722 (offset 1 line).
       > applying patch /nix/store/rz8hplvrxqz4g0x5r2wl4npb7hh6m04a-source-patched/contrib/ffmpeg/A12-ccaption_dec-fix-pts-in-real_time-mode.patch
       > patching file libavcodec/ccaption_dec.c
       > Hunk #1 succeeded at 893 (offset 1 line).
       > applying patch /nix/store/rz8hplvrxqz4g0x5r2wl4npb7hh6m04a-source-patched/contrib/ffmpeg/A13-avformat-matroskaenc-return-error-if-aac-extradata-c.patch
       > patching file libavformat/matroskaenc.c
       > Hunk #1 succeeded at 2994 (offset 56 lines).
       > applying patch /nix/store/rz8hplvrxqz4g0x5r2wl4npb7hh6m04a-source-patched/contrib/ffmpeg/A14-Expose-the-unmodified-Dolby-Vision-RPU-T35-buffers.patch
       > patching file libavcodec/av1dec.c
       > Hunk #1 succeeded at 1019 (offset 5 lines).
       > Hunk #2 succeeded at 1032 (offset 5 lines).
       > patching file libavcodec/libdav1d.c
       > Hunk #1 succeeded at 415 (offset -25 lines).
       > Hunk #2 succeeded at 428 (offset -25 lines).
       > patching file libavutil/frame.h
       > patching file libavutil/side_data.c
       > applying patch /nix/store/rz8hplvrxqz4g0x5r2wl4npb7hh6m04a-source-patched/contrib/ffmpeg/A15-lavc-pgssubdec-Add-graphic-plane-and-cropping.patch
       > patching file libavcodec/pgssubdec.c
       > Hunk #13 FAILED at 616.
       > Hunk #14 succeeded at 731 (offset 2 lines).
       > 1 out of 14 hunks FAILED -- saving rejects to file libavcodec/pgssubdec.c.rej
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.10, NixOS, 26.11 (Zokor), 26.11.20261015.fe13242`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/2g1ydkkflg5kl8hb1f8js0s0p9v4gl53-source`


### Notify maintainers

@Anton-Latukha @wmertens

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
GitHub: https://github.com/NixOS/nixpkgs/issues/576333
