From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: electrum
Date: Wed, 25 Feb 2026 08:00:44 +0000
Message-ID: <493935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493935
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Build *electrum* on unstable commit https://github.com/NixOS/nixpkgs/commit/2fc6539b481e1d2569f25f8799236694180c0993

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/322109527

### Relevant log output
```console
error: Cannot build '/nix/store/6f9piw6mq8jhsaa3hsv1k9pah1398xiv-electrum-4.6.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/2lx14kk1jcip7lxgl1qch40as19qdswb-electrum-4.6.2-dist
         /nix/store/9rmcs8wbrm2hp5aa61dhg6mxr9zspl9s-electrum-4.6.2
       Last 25 log lines:
       > adding 'electrum/wordlist/portuguese.txt'
       > adding 'electrum/wordlist/slip39.txt'
       > adding 'electrum/wordlist/spanish.txt'
       > adding 'electrum-4.6.2.data/data/share/applications/electrum.desktop'
       > adding 'electrum-4.6.2.data/data/share/icons/hicolor/128x128/apps/electrum.png'
       > adding 'electrum-4.6.2.data/data/share/pixmaps/electrum.png'
       > adding 'electrum-4.6.2.data/scripts/electrum'
       > adding 'electrum-4.6.2.dist-info/licenses/AUTHORS'
       > adding 'electrum-4.6.2.dist-info/licenses/LICENCE'
       > adding 'electrum-4.6.2.dist-info/METADATA'
       > adding 'electrum-4.6.2.dist-info/WHEEL'
       > adding 'electrum-4.6.2.dist-info/top_level.txt'
       > adding 'electrum-4.6.2.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Successfully built electrum-4.6.2-py3-none-any.whl
       > Finished creating a wheel...
       > /build/Electrum-4.6.2/dist /build/Electrum-4.6.2
       > Unpacking to: unpacked/electrum-4.6.2...OK
       > Repacking wheel as ./electrum-4.6.2-py3-none-any.whl...OK
       > /build/Electrum-4.6.2
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for electrum-4.6.2-py3-none-any.whl
       >   - electrum-aionostr<0.1,>=0.0.11 not satisfied by version 0.1.0
       For full logs, run:
         nix log /nix/store/6f9piw6mq8jhsaa3hsv1k9pah1398xiv-electrum-4.6.2.drv
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.3, NixOS, 26.05 (Yarara), 26.05.20260217.0182a36`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.33.3`
 - nixpkgs: `/nix/store/dx2qikyb4dyb6hbdfywbmsyla0z5a1h3-source`

### Notify maintainers

@np @prusnak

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
GitHub: https://github.com/NixOS/nixpkgs/issues/493935
