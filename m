From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latte-integrale: fix build with stdc++17
Date: Mon, 19 Oct 2026 19:05:52 +0000
Message-ID: <575710.c6275040440@nixpkgs.nixlore.dev>
In-Reply-To: <575710@nixpkgs.nixlore.dev>
References: <575710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575710#issuecomment-6275040440
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575710`
Commit: `5a6d34f84a170c3975ab679f3604f4295e49ba06`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- latte-integrale

---

latte-integrale
<pre>Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
fixing libtool script ./ltmain.sh
./configure
patching script interpreter paths in ./configure
./configure: interpreter directive changed from &quot;#! /bin/sh&quot; to &quot;/nix/store/i1pdjlwb27ki88zssg5q2h696v1r1m15-bash-5.3p20/bin/sh&quot;
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/wvqfipch90cgyjnaw09ilq8w2lwz7li4-latte-integrale-1.7.6
checking for a BSD-compatible install... /nix/store/913158w9ykwyzyhs2rgzr8rd45244qs6-coreutils-9.12/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/913158w9ykwyzyhs2rgzr8rd45244qs6-coreutils-9.12/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking whether to enable maintainer-specific portions of Makefiles... no
checking whether make supports the include directive... yes (GNU style)
checking for gcc... clang
checking whether the C compiler works... no
configure: error: in `/nix/var/nix/builds/nix-75066-1565200222/latte-int-1.7.6&#x27;:
configure: error: C compiler cannot create executables
See `config.log&#x27; for more details</pre>
