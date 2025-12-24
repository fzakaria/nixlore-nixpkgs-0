From: "derpolipp" <derpolipp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pdf2djvu
Date: Wed, 24 Dec 2025 00:01:25 +0000
Message-ID: <473713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473713
X-GitHub-Login: derpolipp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix-shell -p pdf2djvu`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.pdf2djvu.x86_64-linux/all

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/h1fjwpw3jsjjn12jlb4miwib7804a8w0-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
substituteStream() in derivation pdf2djvu-0.9.19: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'private/autogen')
Running phase: autoreconfPhase
@nix { "action": "setPhase", "phase": "autoreconfPhase" }
$ build_aux=/usr/local/share/libtool/config
$ '[' -d /usr/local/share/libtool/config ]
$ build_aux=/usr/local/share/libtool/build-aux
$ '[' -d /usr/local/share/libtool/build-aux ]
$ build_aux=/nix/store/yacf3wmf7ik4srbihck6b3yjyn8bs8lm-libtool-2.5.4/share/libtool/config
$ '[' -d /nix/store/yacf3wmf7ik4srbihck6b3yjyn8bs8lm-libtool-2.5.4/share/libtool/config ]
$ build_aux=/nix/store/yacf3wmf7ik4srbihck6b3yjyn8bs8lm-libtool-2.5.4/share/libtool/build-aux
$ '[' -d /nix/store/yacf3wmf7ik4srbihck6b3yjyn8bs8lm-libtool-2.5.4/share/libtool/build-aux ]
$ break 2
$ rm -f tools/install-sh
$ cp /nix/store/yacf3wmf7ik4srbihck6b3yjyn8bs8lm-libtool-2.5.4/share/libtool/build-aux/install-sh tools/
$ rm -f tools/config.sub
$ cp /nix/store/yacf3wmf7ik4srbihck6b3yjyn8bs8lm-libtool-2.5.4/share/libtool/build-aux/config.sub tools/
$ rm -f tools/config.guess
$ cp /nix/store/yacf3wmf7ik4srbihck6b3yjyn8bs8lm-libtool-2.5.4/share/libtool/build-aux/config.guess tools/
$ rm -f tools/config.rpath
$ '[' -d /usr/local/share/gettext ]
$ '[' -d /nix/store/kwr2jkqrbf6gsalagrka7gb7yrn71qpi-gettext-0.25.1/share/gettext ]
$ break
$ cp /nix/store/kwr2jkqrbf6gsalagrka7gb7yrn71qpi-gettext-0.25.1/share/gettext/config.rpath tools/
$ mkdir -p m4
$ aclocal -I m4 --install
configure.ac:186: warning: macro 'AM_GNU_GETTEXT' not found in library
configure.ac:187: warning: macro 'AM_GNU_GETTEXT_VERSION' not found in library
configure.ac:188: warning: macro 'AM_ICONV' not found in library
aclocal: installing 'm4/pkg.m4' from '/nix/store/8vdiwpbh0g4avsd6x5v4s0di32vcl3dp-pkg-config-wrapper-0.29.2/share/aclocal/pkg.m4'
$ autoconf
configure.ac:186: error: possibly undefined macro: AM_GNU_GETTEXT
      If this token and others are legitimate, please use m4_pattern_allow.
      See the Autoconf documentation.
configure.ac:187: error: possibly undefined macro: AM_GNU_GETTEXT_VERSION
configure.ac:188: error: possibly undefined macro: AM_ICONV
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.9, NixOS, 26.05 (Yarara), 26.05.20251130.2d293cb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/3w2nr2aq2gp76nb6lh1alx6h10mwvp5d-source`

### Notify maintainers


@pSub 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/473713
