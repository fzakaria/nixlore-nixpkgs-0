From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.DBDPg: fix build with gcc15
Date: Sat, 13 Dec 2025 16:03:06 +0000
Message-ID: <470467.c3649569846@nixpkgs.nixlore.dev>
In-Reply-To: <470467@nixpkgs.nixlore.dev>
References: <470467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470467#issuecomment-3649569846
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 470467`
Commit: `d2d7e632d4aad9934bf054ec2a17f0ebd67e90c4`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- sympa

  :white_check_mark: 21 packages built:

- hydra
- hydra.doc
- munin
- parallel-full
- parallel-full.doc
- parallel-full.man
- perl538Packages.DBDPg
- perl538Packages.DBDPg.devdoc
- perl538Packages.MojoPg
- perl538Packages.MojoPg.devdoc
- perl538Packages.TestPostgreSQL
- perl538Packages.TestPostgreSQL.devdoc
- perlPackages.DBDPg (perl540Packages.DBDPg)
- perlPackages.DBDPg.devdoc (perl540Packages.DBDPg.devdoc)
- perlPackages.MojoPg (perl540Packages.MojoPg)
- perlPackages.MojoPg.devdoc (perl540Packages.MojoPg.devdoc)
- perlPackages.TestPostgreSQL (perl540Packages.TestPostgreSQL)
- perlPackages.TestPostgreSQL.devdoc (perl540Packages.TestPostgreSQL.devdoc)
- pgtop
- rt
- sqitchPg

---

Error logs: `x86_64-linux`

sympa
<pre>find: &#x27;po/sympa/add-lang.pl&#x27;: No such file or directory
applying patch /nix/store/npcmkdk30if0xgwkbcysvdlfkfn7sa0j-make-docs.patch
patching file doc/Makefile.am
Hunk #1 succeeded at 93 (offset 10 lines).
Running phase: autoreconfPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;autoreconfPhase&quot; }
autoreconf: export WARNINGS=
autoreconf: Entering directory &#x27;.&#x27;
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force
configure.ac:30: warning: macro &#x27;AM_PO_SUBDIRS&#x27; not found in library
autoreconf: configure.ac: tracing
autoreconf: configure.ac: not using Libtool
autoreconf: configure.ac: not using Intltool
autoreconf: configure.ac: not using Gtkdoc
autoreconf: running: /nix/store/0a184ki65w8ra3qmn2qc8clamfjmxdfz-autoconf-2.72/bin/autoconf --force
configure.ac:30: error: possibly undefined macro: AM_PO_SUBDIRS
      If this token and others are legitimate, please use m4_pattern_allow.
      See the Autoconf documentation.
autoreconf: error: /nix/store/0a184ki65w8ra3qmn2qc8clamfjmxdfz-autoconf-2.72/bin/autoconf failed with exit status: 1</pre>

---

`sympa` does not build on master
