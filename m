From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: riseup-vpn
Date: Tue, 24 Feb 2026 08:44:23 +0000
Message-ID: <493601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493601
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Build *riseup-vpn* on unstable commit https://github.com/NixOS/nixpkgs/commit/2fc6539b481e1d2569f25f8799236694180c0993

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/322481904

### Relevant log output

```console
error: Cannot build '/nix/store/f8cs9q98yfpb5iivskdxfrq6xwaqxfm5-riseup-vpn-0.24.8.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/9qbpdjg9smahkk5rz7dw27x8xhimbrbp-riseup-vpn-0.24.8
       Last 25 log lines:
       > PLATFORM: linux (Linux)
       > VENDOR_PATH: providers
       > PROVIDER: riseup
       > unlink: cannot unlink 'providers/assets': No such file or directory
       > make: [Makefile:137: relink_vendor] Error 1 (ignored)
       > ============RELINK VENDOR=============
       > ==============BUILD GUI===============
       > TARGET: riseup-vpn
       > VENDOR_PATH: providers
       > [build.sh] VENDOR_PATH = providers
       > [+] Building Bitmask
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
       > WARNING: Could not find qmake spec 'default'.
       > make: *** [Makefile:156: build_gui] Error 1
       For full logs, run:
         nix log /nix/store/f8cs9q98yfpb5iivskdxfrq6xwaqxfm5-riseup-vpn-0.24.8.drv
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

@ju1m 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/493601
