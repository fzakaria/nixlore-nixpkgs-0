From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: polyphone
Date: Tue, 24 Feb 2026 17:25:12 +0000
Message-ID: <493721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493721
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Update to latest via nixos-rebuild, and polyphone fails to build.  Tried from master with the same results.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/322398153

### Relevant log output

```console
error: Cannot build '/nix/store/3bfacrxggqmq0l3z7z8hv4v1xkqzs232-polyphone-2.4.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/fx39nggbxylsbjnsm37gx8fm2gh5ys6i-polyphone-2.4.1
       Last 25 log lines:
       > If this causes problems, reconfigure your locale. See the locale(1) manual
       > for more information.
       > Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
       > Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
       > If this causes problems, reconfigure your locale. See the locale(1) manual
       > for more information.
       > Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
       > Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
       > If this causes problems, reconfigure your locale. See the locale(1) manual
       > for more information.
       > Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
       > Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
       > If this causes problems, reconfigure your locale. See the locale(1) manual
       > for more information.
       > Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
       > Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
       > If this causes problems, reconfigure your locale. See the locale(1) manual
       > for more information.
       > Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
       > Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
       > If this causes problems, reconfigure your locale. See the locale(1) manual
       > for more information.
       > qmake: enabled parallel building
       > qmake: enabled parallel installing
       > substituteStream() in derivation polyphone-2.4.1: ERROR: pattern /nix/store/xkw1b8zpzlrzlbgln2ck3aaa3l0zqcg1-qtbase6-setup-hook/bin/lrelease doesn't match anything in file 'Makefile'
```

### Additional context

_No response_

### System metadata

```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.12, NixOS, 26.05 (Yarara), 26.05.20260217.0182a36`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/dx2qikyb4dyb6hbdfywbmsyla0z5a1h3-source`
```

### Notify maintainers

@Maxdamantus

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
GitHub: https://github.com/NixOS/nixpkgs/issues/493721
