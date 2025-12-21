From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gavrasm
Date: Sun, 21 Dec 2025 04:04:42 +0000
Message-ID: <472872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472872
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Steps to reproduce

nix-build --expr 'with import /home/jrestivo/dev/nixpkgs {config.allowUnfree = true;}; gavrasm' --substituters ""


### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
trying http://www.avr-asm-tutorial.net/gavrasm/v54/gavrasm_sources_lin_54.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   178   0   178   0     0   279     0  --:--:-- --:--:-- --:--:--   279
100   154   0   154   0     0   112     0  --:--:--  0:00:01 --:--:--   233
100 74240   0 74240   0     0 35520     0  --:--:--  0:00:02 --:--:-- 325614
unpacking source archive /build/gavrasm_sources_lin_54.zip
[/build/gavrasm_sources_lin_54.zip]
  End-of-central-directory signature not found.  Either this file is not
  a zipfile, or it constitutes one disk of a multi-part archive.  In the
  latter case the central directory and zipfile comment will be found on
  the last disk(s) of this archive.
unzip:  cannot find zipfile directory in one of /build/gavrasm_sources_lin_54.zip or
        /build/gavrasm_sources_lin_54.zip.zip, and cannot find /build/gavrasm_sources_lin_54.zip.ZIP, period.
do not know how to unpack source archive /build/gavrasm_sources_lin_54.zip
error: Cannot build '/nix/store/fm61s4gj58jx6y4a378wwljjgm5n6z2s-source.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/k3g1iapg7xv8vp5c59p37v7nrvr9h8qh-source
       Last 17 log lines:
       > structuredAttrs is enabled
       >
       > trying http://www.avr-asm-tutorial.net/gavrasm/v54/gavrasm_sources_lin_54.zip
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       > 100   178   0   178   0     0   279     0  --:--:-- --:--:-- --:--:--   279
       > 100   154   0   154   0     0   112     0  --:--:--  0:00:01 --:--:--   233
       > 100 74240   0 74240   0     0 35520     0  --:--:--  0:00:02 --:--:-- 325614
       > unpacking source archive /build/gavrasm_sources_lin_54.zip
       > [/build/gavrasm_sources_lin_54.zip]
       >   End-of-central-directory signature not found.  Either this file is not
       >   a zipfile, or it constitutes one disk of a multi-part archive.  In the
       >   latter case the central directory and zipfile comment will be found on
       >   the last disk(s) of this archive.
       > unzip:  cannot find zipfile directory in one of /build/gavrasm_sources_lin_54.zip or
       >         /build/gavrasm_sources_lin_54.zip.zip, and cannot find /build/gavrasm_sources_lin_54.zip.ZIP, period.
       > do not know how to unpack source archive /build/gavrasm_sources_lin_54.zip
       For full logs, run:
         nix log /nix/store/fm61s4gj58jx6y4a378wwljjgm5n6z2s-source.drv
error: Cannot build '/nix/store/nirvq6xzzv11xcwnlbppck2cbhm4msp0-gavrasm-5.4.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/wry26shsxsbp13grz0yqd66q0km5vnm1-gavrasm-5.4
```

### Additional context

Please do not go to the source website. It is a redirect to something NSFW and full of ads and maybe malware. 

https://aur.archlinux.org/packages/gavrasm the AUR folks don't know where the source went.

I cannot seem to find the source on repology or just by googling. So, I propose we drop it.

Partially addresses #471645



### System metadata

N/A

### Notify maintainers


Pinging maintainer @MarcFontaine in case they know where the source is before I make a PR dropping it.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/472872
