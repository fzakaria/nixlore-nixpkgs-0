From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] extractpdfmark: fix build with gettext 0.25
Date: Sat, 19 Jul 2025 20:12:11 +0000
Message-ID: <425806.c3092549341@nixpkgs.nixlore.dev>
In-Reply-To: <425806@nixpkgs.nixlore.dev>
References: <425806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425806#issuecomment-3092549341
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm getting a failure on Linux.
> 
> ```
> Last 19 log lines:
> ┃        > Running phase: unpackPhase
> ┃        > unpacking source archive /nix/store/m75lqgskfmxs5kyqbqsrjlhih530i4sb-source
> ┃        > source root is source
> ┃        > Running phase: patchPhase
> ┃        > Running phase: autoreconfPhase
> ┃        > autoreconf: export WARNINGS=
> ┃        > autoreconf: Entering directory '.'
> ┃        > autoreconf: configure.ac: not using Gettext
> ┃        > autoreconf: running: aclocal --force -I m4
> ┃        > configure.ac:184: warning: macro 'AM_ICONV' not found in library
> ┃        > autoreconf: configure.ac: tracing
> ┃        > autoreconf: configure.ac: not using Libtool
> ┃        > autoreconf: configure.ac: not using Intltool
> ┃        > autoreconf: configure.ac: not using Gtkdoc
> ┃        > autoreconf: running: /nix/store/0qmqybsb86p5g6vqxj992grj9hyh72wa-autoconf-2.72/bin/autoconf --force
> ┃        > configure.ac:184: error: possibly undefined macro: AM_ICONV
> ┃        >       If this token and others are legitimate, please use m4_pattern_allow.
> ┃        >       See the Autoconf documentation.
> ┃        > autoreconf: error: /nix/store/0qmqybsb86p5g6vqxj992grj9hyh72wa-autoconf-2.72/bin/autoconf failed with exit status: 1
> ```

Are you testing on unstable?
This PR has only recently been merged into master and has not reached unstable yet.
