From: "boogiewoogit" <boogiewoogit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pcmanfm
Date: Wed, 16 Jul 2025 10:42:21 +0000
Message-ID: <425753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425753
X-GitHub-Login: boogiewoogit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix-shell -p pcmanfm`

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/kxbhz3nddjlg78n900l5bnik9pbzbl8s-pcmanfm-1.4.0.drv' failed with exit code 1;
       last 25 log lines:
       > aclocal.m4:362: GLIB_WITH_NLS is expanded from...
       > aclocal.m4:578: GLIB_GNU_GETTEXT is expanded from...
       > aclocal.m4:678: AM_GLIB_GNU_GETTEXT is expanded from...
       > configure.ac:125: the top level
       > configure.ac:125: warning: The macro 'AC_TRY_LINK' is obsolete.
       > configure.ac:125: You should run autoupdate.
       > ./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
       > lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
       > ./lib/autoconf/headers.m4:89: _AC_CHECK_HEADER_COMPILE is expanded from...
       > ./lib/autoconf/headers.m4:56: AC_CHECK_HEADER is expanded from...
       > aclocal.m4:362: GLIB_WITH_NLS is expanded from...
       > aclocal.m4:578: GLIB_GNU_GETTEXT is expanded from...
       > aclocal.m4:678: AM_GLIB_GNU_GETTEXT is expanded from...
       > configure.ac:125: the top level
       > configure.ac:125: warning: The macro 'AC_OUTPUT_COMMANDS' is obsolete.
       > configure.ac:125: You should run autoupdate.
       > ./lib/autoconf/status.m4:1025: AC_OUTPUT_COMMANDS is expanded from...
       > aclocal.m4:362: GLIB_WITH_NLS is expanded from...
       > aclocal.m4:578: GLIB_GNU_GETTEXT is expanded from...
       > aclocal.m4:678: AM_GLIB_GNU_GETTEXT is expanded from...
       > configure.ac:125: the top level
       > configure:5830: error: possibly undefined macro: AM_NLS
       >       If this token and others are legitimate, please use m4_pattern_allow.
       >       See the Autoconf documentation.
       > autoreconf: error: /nix/store/0qmqybsb86p5g6vqxj992grj9hyh72wa-autoconf-2.72/bin/autoconf failed with exit status: 1
       For full logs, run 'nix log /nix/store/kxbhz3nddjlg78n900l5bnik9pbzbl8s-pcmanfm-1.4.0.drv'.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.37, NixOS, 25.11 (Xantusia), 25.11.20250714.62e0f05`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0-dev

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
GitHub: https://github.com/NixOS/nixpkgs/issues/425753
