From: "galenhuntington" <galenhuntington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mldonkey
Date: Tue, 15 Jul 2025 20:55:57 +0000
Message-ID: <425557.c3075611062@nixpkgs.nixlore.dev>
In-Reply-To: <425557@nixpkgs.nixlore.dev>
References: <425557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425557#issuecomment-3075611062
X-GitHub-Login: galenhuntington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is this phase of the logs for the most recent successful build:
```
Running phase: unpackPhase
unpacking source archive /nix/store/5asn0an5gr95p8sjli9d2dvz3g79rf82-source
source root is source
Running phase: patchPhase
Running phase: autoreconfPhase
autoreconf: export WARNINGS=
autoreconf: warning: autoconf input should be named 'configure.ac', not 'configure.in'
autoreconf: Entering directory '.'
autoreconf: configure.in: not using Gettext
autoreconf: running: aclocal --force 
aclocal: warning: autoconf input should be named 'configure.ac', not 'configure.in'
autoreconf: configure.in: tracing
autoreconf: configure.in: not using Libtool
autoreconf: configure.in: not using Intltool
autoreconf: configure.in: not using Gtkdoc
autoreconf: running: /nix/store/xk2imnmfvs9i6nngdy7vasd4i543bjw6-autoconf-2.72/bin/autoconf --force
configure.in:10: warning: The macro 'AC_CONFIG_HEADER' is obsolete.
configure.in:10: You should run autoupdate.
./lib/autoconf/status.m4:719: AC_CONFIG_HEADER is expanded from...
configure.in:10: the top level
autoreconf: running: /nix/store/xk2imnmfvs9i6nngdy7vasd4i543bjw6-autoconf-2.72/bin/autoheader --force
autoheader: warning: autoconf input should be named 'configure.ac', not 'configure.in'
autoreconf: configure.in: not using Automake
autoreconf: Leaving directory '.'
```
