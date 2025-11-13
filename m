From: "codebam" <codebam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rocdbgapi
Date: Thu, 13 Nov 2025 05:34:13 +0000
Message-ID: <461156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461156
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

- rebuild with rocm

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: builder for '/nix/store/ws8gx79g8x1rwlxr4fvlsbq7j936xk6l-rocdbgapi-6.4.3.drv' failed with exit code 2;
       last 25 log lines:
       > (/nix/store/4glr2fcpfgc66nxzhgkz28byy3qa7pdp-texlive-2025-env-texmfdist/tex/lat
       > ex/colortbl/colortbl.sty)
       > (/nix/store/4glr2fcpfgc66nxzhgkz28byy3qa7pdp-texlive-2025-env-texmfdist/tex/lat
       > ex/tools/longtable.sty)
       >
       > ! LaTeX Error: File `xltabular.sty' not found.
       >
       > Type X to quit or <RETURN> to proceed,
       > or enter new name. (Default extension: sty)
       >
       > Enter file name:
       > ! Emergency stop.
       > <read *>
       >
       > l.15 \RequirePackage
       >                     {tabularray}^^M
       > !  ==> Fatal error occurred, no output PDF file produced!
       > Transcript written on refman.log.
       > Please consult refman.log to see the error messages
       > make[4]: *** [Makefile:12: refman.pdf] Error 1
       > make[3]: *** [CMakeFiles/doc.dir/build.make:77: doc/html/index.html] Error 2
       > make[3]: *** Deleting file 'doc/html/index.html'
       > make[2]: *** [CMakeFiles/Makefile2:120: CMakeFiles/doc.dir/all] Error 2
       > make[1]: *** [CMakeFiles/Makefile2:127: CMakeFiles/doc.dir/rule] Error 2
       > make: *** [Makefile:202: doc] Error 2
       For full logs, run:
               nix log /nix/store/ws8gx79g8x1rwlxr4fvlsbq7j936xk6l-rocdbgapi-6.4.3.drv
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7-xanmod1, NixOS, 25.11 (Xantusia), 25.11.20251110.e1ce86c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0-pre20251107-dev_3ad1af8
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/codebam/.config/nix/nix.conf:/nix/store/gfcrc0x3p3y8qj9a9qp0wb7ycxmqhyfg-stylix-kde-config/nix/nix.conf:/home/codebam/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/codebam/.nix-profile/etc/xdg/nix/nix.conf:/home/codebam/.local/state/nix/profile/etc/xdg/nix/nix.conf:/home/codebam/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/codebam/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/ljkxqvd5i5qffhb0xpr9x1pcyqcyrj3r-lix-2.94.0-pre20251107-dev_3ad1af8/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/6dlljh9mzv3zswkjjw0k5rwikfxn9c6m-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/461156
