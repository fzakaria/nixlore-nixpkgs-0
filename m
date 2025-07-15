From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: junkie
Date: Tue, 15 Jul 2025 08:57:24 +0000
Message-ID: <425343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425343
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

```
nix-shell -p junkie
```

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
this derivation will be built:
  /nix/store/r8g8vpi0f5yf46w6198whmq050k9dbp2-junkie-2.8.0.drv
building '/nix/store/r8g8vpi0f5yf46w6198whmq050k9dbp2-junkie-2.8.0.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/rlyg71knykygmb5w3x4vvirl8x1jy8ik-source
source root is source
Running phase: patchPhase
applying patch /nix/store/fcxlsks4a3098iqzm2v7yn4npqpsrcm1-fno-common.patch
patching file include/junkie/proto/deduplication.h
patching file plugins/nettop/nettop.c
patching file src/nettrack.h
patching file src/pkt_source.h
Hunk #1 succeeded at 51 with fuzz 1.
patching file src/plugins.h
Running phase: autoreconfPhase
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force -I m4
configure.ac:38: warning: macro 'AM_ICONV' not found in library
build-aux/git-version-gen: line 19: git: not found
sh: line 1: git: command not found
sh: line 1: git: command not found
sh: line 1: git: command not found
sh: line 1: hostname: command not found
autoreconf: configure.ac: tracing
build-aux/git-version-gen: line 19: git: not found
sh: line 1: git: command not found
sh: line 1: git: command not found
sh: line 1: git: command not found
sh: line 1: hostname: command not found
autoreconf: running: libtoolize --copy --force
libtoolize: putting auxiliary files in AC_CONFIG_AUX_DIR, 'build-aux'.
libtoolize: copying file 'build-aux/ltmain.sh'
libtoolize: putting macros in AC_CONFIG_MACRO_DIRS, 'm4'.
libtoolize: copying file 'm4/libtool.m4'
libtoolize: copying file 'm4/ltoptions.m4'
libtoolize: copying file 'm4/ltsugar.m4'
libtoolize: copying file 'm4/ltversion.m4'
libtoolize: copying file 'm4/lt~obsolete.m4'
autoreconf: configure.ac: not using Intltool
autoreconf: configure.ac: not using Gtkdoc
autoreconf: running: aclocal --force -I m4
configure.ac:38: warning: macro 'AM_ICONV' not found in library
build-aux/git-version-gen: line 19: git: not found
sh: line 1: git: command not found
sh: line 1: git: command not found
sh: line 1: git: command not found
sh: line 1: hostname: command not found
autoreconf: running: /nix/store/0qmqybsb86p5g6vqxj992grj9hyh72wa-autoconf-2.72/bin/autoconf --force
build-aux/git-version-gen: line 19: git: not found
sh: line 1: git: command not found
sh: line 1: git: command not found
sh: line 1: git: command not found
sh: line 1: hostname: command not found
configure.ac:26: warning: The macro 'AC_PROG_LIBTOOL' is obsolete.
configure.ac:26: You should run autoupdate.
m4/libtool.m4:100: AC_PROG_LIBTOOL is expanded from...
configure.ac:26: the top level
configure.ac:89: warning: The macro 'AC_HELP_STRING' is obsolete.
configure.ac:89: You should run autoupdate.
./lib/autoconf/general.m4:204: AC_HELP_STRING is expanded from...
configure.ac:89: the top level
configure.ac:38: error: possibly undefined macro: AM_ICONV
      If this token and others are legitimate, please use m4_pattern_allow.
      See the Autoconf documentation.
autoreconf: error: /nix/store/0qmqybsb86p5g6vqxj992grj9hyh72wa-autoconf-2.72/bin/autoconf failed with exit status: 1
error: builder for '/nix/store/r8g8vpi0f5yf46w6198whmq050k9dbp2-junkie-2.8.0.drv' failed with exit code 1;
       last 25 log lines:
       > autoreconf: running: aclocal --force -I m4
       > configure.ac:38: warning: macro 'AM_ICONV' not found in library
       > build-aux/git-version-gen: line 19: git: not found
       > sh: line 1: git: command not found
       > sh: line 1: git: command not found
       > sh: line 1: git: command not found
       > sh: line 1: hostname: command not found
       > autoreconf: running: /nix/store/0qmqybsb86p5g6vqxj992grj9hyh72wa-autoconf-2.72/bin/autoconf --force
       > build-aux/git-version-gen: line 19: git: not found
       > sh: line 1: git: command not found
       > sh: line 1: git: command not found
       > sh: line 1: git: command not found
       > sh: line 1: hostname: command not found
       > configure.ac:26: warning: The macro 'AC_PROG_LIBTOOL' is obsolete.
       > configure.ac:26: You should run autoupdate.
       > m4/libtool.m4:100: AC_PROG_LIBTOOL is expanded from...
       > configure.ac:26: the top level
       > configure.ac:89: warning: The macro 'AC_HELP_STRING' is obsolete.
       > configure.ac:89: You should run autoupdate.
       > ./lib/autoconf/general.m4:204: AC_HELP_STRING is expanded from...
       > configure.ac:89: the top level
       > configure.ac:38: error: possibly undefined macro: AM_ICONV
       >       If this token and others are legitimate, please use m4_pattern_allow.
       >       See the Autoconf documentation.
       > autoreconf: error: /nix/store/0qmqybsb86p5g6vqxj992grj9hyh72wa-autoconf-2.72/bin/autoconf failed with exit status: 1
       For full logs, run:
         nix log /nix/store/r8g8vpi0f5yf46w6198whmq050k9dbp2-junkie-2.8.0.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.37, Athena OS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/store/m305283ray2vnd2n01q228lb718kykh2-nixos/nixos`

### Notify maintainers


@rixed 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/425343
