From: "Red-M" <Red-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gtkspell2
Date: Thu, 17 Jul 2025 09:34:57 +0000
Message-ID: <426046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426046
X-GitHub-Login: Red-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. Try to build a package that needs gtkspell2, eg, bitlbee/pidgin


### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/301792817

### Relevant log output

```console
error: builder for '/nix/store/0rwanbh45v7xz2xvlrnhr19p4dn7mrp7-gtkspell-2.0.16.drv' failed with exit code 1;
       last 25 log lines:
       > lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
       > ./lib/autoconf/headers.m4:89: _AC_CHECK_HEADER_COMPILE is expanded from...
       > ./lib/autoconf/headers.m4:56: AC_CHECK_HEADER is expanded from...
       > aclocal.m4:752: GLIB_WITH_NLS is expanded from...
       > aclocal.m4:968: GLIB_GNU_GETTEXT is expanded from...
       > aclocal.m4:1068: AM_GLIB_GNU_GETTEXT is expanded from...
       > configure.ac:79: the top level
       > configure.ac:79: warning: The macro 'AC_OUTPUT_COMMANDS' is obsolete.
       > configure.ac:79: You should run autoupdate.
       > ./lib/autoconf/status.m4:1025: AC_OUTPUT_COMMANDS is expanded from...
       > aclocal.m4:752: GLIB_WITH_NLS is expanded from...
       > aclocal.m4:968: GLIB_GNU_GETTEXT is expanded from...
       > aclocal.m4:1068: AM_GLIB_GNU_GETTEXT is expanded from...
       > configure.ac:79: the top level
       > configure.ac:83: warning: AM_NLS is m4_require'd but not m4_defun'd
       > aclocal.m4:302: IT_PROG_INTLTOOL is expanded from...
       > configure.ac:83: the top level
       > configure.ac:87: warning: The macro 'AM_PROG_LIBTOOL' is obsolete.
       > configure.ac:87: You should run autoupdate.
       > aclocal.m4:1190: AM_PROG_LIBTOOL is expanded from...
       > configure.ac:87: the top level
       > configure:14773: error: possibly undefined macro: AM_NLS
       >       If this token and others are legitimate, please use m4_pattern_allow.
       >       See the Autoconf documentation.
       > autoreconf: error: /nix/store/0qmqybsb86p5g6vqxj992grj9hyh72wa-autoconf-2.72/bin/autoconf failed with exit status: 1
       For full logs, run 'nix log /nix/store/0rwanbh45v7xz2xvlrnhr19p4dn7mrp7-gtkspell-2.0.16.drv'.
error: 1 dependencies of derivation '/nix/store/x813lavc1hcbx4kcf5z2y15dnw46b5zg-pidgin-2.14.14.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9pfq7zrr70s21bzwg59fz29czhd9m7s9-bitlbee-3.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/28l4kbgv1k8qjcl4j4xp8zjb85108w7k-purple-matrix-unstable-2019-06-06.drv' failed to build
error: 2 dependencies of derivation '/nix/store/jvr20w66safri2xqvg90sab00w80m7f1-unit-bitlbee.service.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.5, NixOS, 25.11 (Xantusia), 25.11.20250708.9807714`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /root/.config/nix/nix.conf:/root/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/root/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/root/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/root/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/7rxv9mq5cx4118iwxy0p42ivbl1hiigx-lix-2.93.1/share`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/bgl6ldj5ihbwcq8p42z3a0qzgqafgk2b-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/426046
