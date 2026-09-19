From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gel-server: init at 7.1
Date: Sat, 19 Sep 2026 17:56:21 +0000
Message-ID: <564944.c5744120675@nixpkgs.nixlore.dev>
In-Reply-To: <564944@nixpkgs.nixlore.dev>
References: <564944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564944#issuecomment-5744120675
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 564944 --additional-package nixosTests.gel-server`
Commit: [`f5ef08a07bc5dc42521ad24cfc3734ae560adac1`](https://github.com/NixOS/nixpkgs/commit/f5ef08a07bc5dc42521ad24cfc3734ae560adac1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f5ef08a07bc5dc42521ad24cfc3734ae560adac1..pull/564944/head))
Merge: [`7a200312078f4e2127fcc4f14e5b4b5e6ea1b256`](https://github.com/NixOS/nixpkgs/commit/7a200312078f4e2127fcc4f14e5b4b5e6ea1b256)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/35448865147

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 12 packages failed to build:

- gel-postgresql
- gel-server
- gel-server.dist
- nixosTests.gel-server
- python313Packages.gel
- python313Packages.gel.dist
- python313Packages.parsing
- python313Packages.parsing.dist
- python314Packages.gel
- python314Packages.gel.dist
- python314Packages.parsing
- python314Packages.parsing.dist

---

Error logs: `x86_64-linux`

gel-postgresql
<pre>checking whether to build with SELinux support... no
checking whether to build with systemd support... no
checking whether to build with XML support... no
checking whether to build with LZ4 support... yes
checking for liblz4... yes
checking whether to build with ZSTD support... yes
checking for libzstd &gt;= 1.4.0... yes
checking for strip... strip
checking whether it is possible to strip libraries... yes
checking for ar... ar
checking for a BSD-compatible install... /nix/store/xjl7p8dvyk2j53kqf7f43kdj4ypbxz7g-coreutils-9.11/bin/install -c
checking for tar... /nix/store/41l3h8s1lr518n03bsrzv5vsf37bhnb9-gnutar-1.35/bin/tar
checking whether ln -s works... yes
checking for a thread-safe mkdir -p... /nix/store/xjl7p8dvyk2j53kqf7f43kdj4ypbxz7g-coreutils-9.11/bin/mkdir -p
checking for bison... /nix/store/fi9vl50qlv31s4znx7mlaz2zh90as3ql-bison-3.8.2/bin/bison
configure: using bison (GNU Bison) 3.8.2
checking for flex... /nix/store/v98fj7m3dafgxlvhgdb00m8kc7z7w195-flex-2.6.4/bin/flex
configure: using flex 2.6.4
checking for perl... no
configure: error: Perl not found</pre>

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 12 packages failed to build:

- gel-postgresql
- gel-server
- gel-server.dist
- nixosTests.gel-server
- python313Packages.gel
- python313Packages.gel.dist
- python313Packages.parsing
- python313Packages.parsing.dist
- python314Packages.gel
- python314Packages.gel.dist
- python314Packages.parsing
- python314Packages.parsing.dist

---

Error logs: `aarch64-linux`

gel-postgresql
<pre>checking whether to build with SELinux support... no
checking whether to build with systemd support... no
checking whether to build with XML support... no
checking whether to build with LZ4 support... yes
checking for liblz4... yes
checking whether to build with ZSTD support... yes
checking for libzstd &gt;= 1.4.0... yes
checking for strip... strip
checking whether it is possible to strip libraries... yes
checking for ar... ar
checking for a BSD-compatible install... /nix/store/p7xdvcvl4aw7m229qzlq601aq0w0nb9n-coreutils-9.11/bin/install -c
checking for tar... /nix/store/fkj1d0n3il4r85d52446sc5q0n3a5393-gnutar-1.35/bin/tar
checking whether ln -s works... yes
checking for a thread-safe mkdir -p... /nix/store/p7xdvcvl4aw7m229qzlq601aq0w0nb9n-coreutils-9.11/bin/mkdir -p
checking for bison... /nix/store/p6ka9xplph4gwqqmwa0k66kxvjc0pff5-bison-3.8.2/bin/bison
configure: using bison (GNU Bison) 3.8.2
checking for flex... /nix/store/mrp416d2sm5q58y27gc8yl5rj3z8zafn-flex-2.6.4/bin/flex
configure: using flex 2.6.4
checking for perl... no
configure: error: Perl not found</pre>
