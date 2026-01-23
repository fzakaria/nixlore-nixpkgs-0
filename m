From: "qxrein" <qxrein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ciscoPacketTracer8
Date: Fri, 23 Jan 2026 16:41:11 +0000
Message-ID: <483113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483113
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

When building Cisco packet tracker

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/r1sq40b2jg5g7zaibwfbfnw680kprcc5-CiscoPacketTracer822_amd64_signed.deb.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/6hjgf7b5vg9nqa4hl150pxdcs8xf4i15-CiscoPacketTracer822_amd64_signed.deb
       Last 11 log lines:
       >
       > ***
       > Unfortunately, we cannot download file CiscoPacketTracer822_amd64_signed.deb automatically.
       > Please go to https://www.netacad.com to download it yourself, and add it to the Nix store
       > using either
       >   nix-store --add-fixed sha256 CiscoPacketTracer822_amd64_signed.deb
       > or
       >   nix-prefetch-url --type sha256 file:///path/to/CiscoPacketTracer822_amd64_signed.deb
       >
       > ***
       >
       For full logs, run:
         nix log /nix/store/r1sq40b2jg5g7zaibwfbfnw680kprcc5-CiscoPacketTracer822_amd64_signed.deb.drv
error: Cannot build '/nix/store/23jgjc2cw49zkz446x0b25xfr092ydh4-ciscoPacketTracer8-unwrapped.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/6qppy5m8ghk1bypmcc3naar393vyd4dp-ciscoPacketTracer8-unwrapped
error: Cannot build '/nix/store/844x72bb6q9jvvxmlrjy96y4w98fcsm6-ciscoPacketTracer8-8.2.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/qykal7k1a7mc5l0yidymhz0x0km71xsh-ciscoPacketTracer8-8.2.2
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.1, NixOS, 26.05 (Yarara), 26.05.20251218.c6245e8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"nixos, nixpkgs, unstable"`
 - nixpkgs: `/nix/store/rgxzk8sn2rgiisgrmsfai40xzyc177qb-nixpkgs/nixpkgs`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/483113
