From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.13-ocrmypdf
Date: Tue, 24 Feb 2026 09:28:53 +0000
Message-ID: <493608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493608
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Build the package.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/322422058

### Relevant log output

```console
error: Cannot build '/nix/store/p3mmb2cq6zh42m185x6gq1m053fiyplj-python3.13-ocrmypdf-17.1.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/k3zdrbs2da24frymkxrdgf9dydidc638-python3.13-ocrmypdf-17.1.0
         /nix/store/rq393bdy1l7y301q5pm7ic7lw59qm7fw-python3.13-ocrmypdf-17.1.0-dist
       Last 25 log lines:
       > Sourcing pytest-check-hook
       > Using pytestCheckPhase
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/32g204194i83410wqijxlicxmrpm2vcl-source
       > source root is source
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/uv.lock"
       > Running phase: patchPhase
       > applying patch /nix/store/lsg6nbsycl6azl0zb91pniacj0yynbcm-use-pillow-heif.patch
       > patching file pyproject.toml
       > Hunk #1 succeeded at 17 (offset 1 line).
       > patching file src/ocrmypdf/_pipeline.py
       > Hunk #1 succeeded at 48 with fuzz 1 (offset 6 lines).
       > applying patch /nix/store/z5liqlv6vbqydj2mn4sk0avbnf464dzq-paths.patch
       > patching file src/ocrmypdf/_exec/ghostscript.py
       > Hunk #1 succeeded at 35 (offset 4 lines).
       > patching file src/ocrmypdf/_exec/jbig2enc.py
       > Hunk #2 FAILED at 33.
       > Hunk #3 succeeded at 32 (offset -18 lines).
       > 1 out of 3 hunks FAILED -- saving rejects to file src/ocrmypdf/_exec/jbig2enc.py.rej
       > patching file src/ocrmypdf/_exec/pngquant.py
       > patching file src/ocrmypdf/_exec/tesseract.py
       > Hunk #1 succeeded at 116 (offset 21 lines).
       > Hunk #2 succeeded at 134 (offset 21 lines).
       > Hunk #3 succeeded at 156 (offset 21 lines).
       > patching file src/ocrmypdf/_exec/unpaper.py
       For full logs, run:
         nix log /nix/store/p3mmb2cq6zh42m185x6gq1m053fiyplj-python3.13-ocrmypdf-17.1.0.drv
error: Cannot build '/nix/store/972f45dl0skxhr6a7r4yldk1pspjjir5-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/xidglc2mxs1mplyg4xjzhsv5rb1akdna-system-path
error: Cannot build '/nix/store/yrrj7vgqa6bygljj8k4z104rc6g94wa1-nixos-system-nixos-thinkpad-26.05.20260223.2fc6539.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/9cwsaqfl9zp2pi0rvw0lw9jgaywx129k-nixos-system-nixos-thinkpad-26.05.20260223.2fc6539
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/etc/nixos#nixosConfigurations."nixos-thinkpad".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```

### Additional context

_No response_

### System metadata

 system: `"x86_64-linux"`
 - host os: `Linux 6.18.9-zen1, NixOS, 26.05 (Yarara), 26.05.20260217.0182a36`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/dx2qikyb4dyb6hbdfywbmsyla0z5a1h3-source`


### Notify maintainers

@dotlambda 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/493608
