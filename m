From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [staging] Build failure: texinfoInteractive
Date: Mon, 15 Dec 2025 08:42:20 +0000
Message-ID: <470961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470961
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix build nixpkgs/dc05cdb0ced63fee5124d22a5cc43a0eab3a23bb#texinfoInteractive`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/bl7g4hcw6lfq6i88zj3q5m09l8qd94zd-texinfo-interactive-7.2.drv' failed with exit code 2;
       last 25 log lines:
       > # PASS:  7
       > # SKIP:  40
       > # XFAIL: 0
       > # FAIL:  78
       > # XPASS: 0
       > # ERROR: 0
       > ============================================================================
       > See tp/tests/test-suite.log for debugging.
       > Some test(s) failed.  Please report this to bug-texinfo@gnu.org,
       > together with the test-suite.log file (gzipped) and your system
       > information.  Thanks.
       > ============================================================================
       > make[6]: *** [Makefile:2362: test-suite.log] Error 1
       > make[6]: Leaving directory '/build/texinfo-7.2/tp/tests'
       > make[5]: *** [Makefile:2497: check-TESTS] Error 2
       > make[5]: Leaving directory '/build/texinfo-7.2/tp/tests'
       > make[4]: *** [Makefile:3462: check-am] Error 2
       > make[4]: Leaving directory '/build/texinfo-7.2/tp/tests'
       > make[3]: *** [Makefile:2255: check-recursive] Error 1
       > make[3]: Leaving directory '/build/texinfo-7.2/tp/tests'
       > make[2]: *** [Makefile:4778: check-recursive] Error 1
       > make[2]: Leaving directory '/build/texinfo-7.2/tp'
       > make[1]: *** [Makefile:1957: check-recursive] Error 1
       > make[1]: Leaving directory '/build/texinfo-7.2'
       > make: *** [Makefile:2253: check] Error 2
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.8, NixOS, 26.05 (Yarara), 26.05.20251204.835c620`
 - multi-user?: `yes`
 - sandbox: `yes`
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - version: `nix-env (Lix, like Nix) 2.95.0-pre20251203-dev_3fcfedc
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/yuka/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/yuka/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/yuka/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/yuka/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/a98jk522y8c45cx8yfa20nblkljnhaph-lix-2.95.0-pre20251203-dev_3fcfedc/share`
 - nixpkgs: `/nix/store/1l10zj1vfgmgdk2y257wqlj03ydh52vm-source`


### Notify maintainers

@oxij 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/470961
