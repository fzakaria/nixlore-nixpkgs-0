From: "Red-M" <Red-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gimp-plugin-resynthesizer
Date: Mon, 21 Jul 2025 14:05:48 +0000
Message-ID: <427155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427155
X-GitHub-Login: Red-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. Try to build a package that needs gimp-plugin-resynthesizer, eg, gimp-with-plugins

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/303087269

### Relevant log output

```console
error: builder for '/nix/store/3hg9mfv3i7vv9c9ffsarhswl8110gbzg-gimp-plugin-resynthesizer-2.0.3.drv' failed with exit code 1;
       last 25 log lines:
       > aclocal.m4:172: GLIB_WITH_NLS is expanded from...
       > aclocal.m4:388: GLIB_GNU_GETTEXT is expanded from...
       > aclocal.m4:488: AM_GLIB_GNU_GETTEXT is expanded from...
       > configure.ac:82: the top level
       > configure.ac:82: warning: The macro 'AC_TRY_LINK' is obsolete.
       > configure.ac:82: You should run autoupdate.
       > ./lib/autoconf/general.m4:2918: AC_TRY_LINK is expanded from...
       > lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
       > ./lib/autoconf/headers.m4:89: _AC_CHECK_HEADER_COMPILE is expanded from...
       > ./lib/autoconf/headers.m4:56: AC_CHECK_HEADER is expanded from...
       > aclocal.m4:172: GLIB_WITH_NLS is expanded from...
       > aclocal.m4:388: GLIB_GNU_GETTEXT is expanded from...
       > aclocal.m4:488: AM_GLIB_GNU_GETTEXT is expanded from...
       > configure.ac:82: the top level
       > configure.ac:82: warning: The macro 'AC_OUTPUT_COMMANDS' is obsolete.
       > configure.ac:82: You should run autoupdate.
       > ./lib/autoconf/status.m4:1025: AC_OUTPUT_COMMANDS is expanded from...
       > aclocal.m4:172: GLIB_WITH_NLS is expanded from...
       > aclocal.m4:388: GLIB_GNU_GETTEXT is expanded from...
       > aclocal.m4:488: AM_GLIB_GNU_GETTEXT is expanded from...
       > configure.ac:82: the top level
       > configure:6852: error: possibly undefined macro: AM_NLS
       >       If this token and others are legitimate, please use m4_pattern_allow.
       >       See the Autoconf documentation.
       > autoreconf: error: /nix/store/0qmqybsb86p5g6vqxj992grj9hyh72wa-autoconf-2.72/bin/autoconf failed with exit status: 1
       For full logs, run 'nix log /nix/store/3hg9mfv3i7vv9c9ffsarhswl8110gbzg-gimp-plugin-resynthesizer-2.0.3.drv'.
error: 1 dependencies of derivation '/nix/store/0nh5hzmajwfm96ad71c7wkg4xc8z0fnp-gimp-with-plugins-2.10.38.drv' failed to build
```

### Additional context

This is the same macro issue that is in other packages, eg, #426046 

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.6, NixOS, 25.11 (Xantusia), 25.11.20250719.c87b95e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /root/.config/nix/nix.conf:/root/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/root/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/root/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/root/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/bkdn636k5fqvvfagnwn5bxda2r5nv7ga-lix-2.91.3/share`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/3abvz230bn897gbja4y653jx152m9fqw-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/427155
