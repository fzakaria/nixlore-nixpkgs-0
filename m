From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build2-bootstrap: fix building with new clang/libcpp
Date: Wed, 15 Apr 2026 01:42:19 +0000
Message-ID: <510145.c4248541726@nixpkgs.nixlore.dev>
In-Reply-To: <510145@nixpkgs.nixlore.dev>
References: <510145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510145#issuecomment-4248541726
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 510145`
Commit: `2290caceb6343f64a944cd5731a2a271509ccfb8`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- libcutl

  :white_check_mark: 26 packages built:

- bdep
- bdep.doc
- bdep.man
- bpkg
- bpkg.doc
- bpkg.man
- build2
- build2-bootstrap
- build2.dev
- build2.doc
- build2.man
- libbpkg
- libbpkg.dev
- libbpkg.doc
- libbutl
- libbutl.dev
- libbutl.doc
- libodb
- libodb-sqlite
- libodb-sqlite.dev
- libodb-sqlite.doc
- libodb.dev
- libodb.doc
- libstudxml
- libstudxml.dev
- libstudxml.doc

---

Error logs: `aarch64-darwin`

libcutl
<pre>  info: while updating libcutl/lib{cutl}
  info: while updating dir{libcutl/}
  info: while updating dir{./}
 54% of targets updated
 56% of targets updated
 58% of targets updated
 60% of targets updated
 64% of targets updated
 72% of targets updated
 77% of targets updated
 81% of targets updated
 83% of targets updated
 87% of targets updated
 89% of targets updated
 91% of targets updated
 93% of targets updated
 95% of targets updated
 97% of targets updated

info: failed to update dir{./}</pre>

libcutl failure's unrelated
