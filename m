From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guile-zlib: disable tests
Date: Sun, 01 Mar 2026 12:06:25 +0000
Message-ID: <494567.c3979839043@nixpkgs.nixlore.dev>
In-Reply-To: <494567@nixpkgs.nixlore.dev>
References: <494567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494567#issuecomment-3979839043
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 494567`
Commit: `e781d6b2b63adf8eb33dfb696382b8fd1322b5ad`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- guix

  :white_check_mark: 1 package built:

- guile-zlib

---

Error logs: `x86_64-linux`

guix
<pre>checking for guile-3.0... no
checking for guile3.0... no
checking for guile-3... no
checking for guile3... no
checking for guile... /nix/store/rh8msn5829s1yhziyjb3dnbqrcvmwrhd-guile-3.0.11/bin/guile
checking for Guile version &gt;= 3.0... 3.0.11
checking for guild... /nix/store/rh8msn5829s1yhziyjb3dnbqrcvmwrhd-guile-3.0.11/bin/guild
checking for guile-config... /nix/store/rh8msn5829s1yhziyjb3dnbqrcvmwrhd-guile-3.0.11/bin/guile-config
checking for guile-3.0 &gt;= 3.0.3... yes
checking for guile-3.0... yes
checking if (gnutls) is available... yes
checking if (git) is available... yes
checking if (git) exports `graph-descendant?&#x27;... yes
checking whether Guile-JSON is available and recent enough... yes
checking whether Guile-Sqlite3 is available and recent enough... yes
checking whether Guile-Gcrypt is available and recent enough... yes
checking whether Guile-Git is available and recent enough... yes
checking if (htmlprag) exports `%strict-tokenizer?&#x27;... yes
checking whether Guile-zlib is available and recent enough... no
configure: error: A recent Guile-zlib could not be found; please install it.</pre>
