From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastcrw: init at 0.32.0
Date: Mon, 31 Aug 2026 02:20:41 +0000
Message-ID: <557955.c5472902441@nixpkgs.nixlore.dev>
In-Reply-To: <557955@nixpkgs.nixlore.dev>
References: <557955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557955#issuecomment-5472902441
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 557955`
Commit: `85509531f7018df9c1fb2e9cd66a38d64e5ee49f`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- fastcrw

---

fastcrw
<pre>all doctests ran in 18.03s; merged doctests compilation took 18.02s
   Doc-tests crw_search

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

   Doc-tests crw_server

running 1 test
test crates/crw-server/src/lib.rs - (line 13) ... ignored

test result: ok. 0 passed; 0 failed; 1 ignored; 0 measured; 0 filtered out; finished in 0.00s

all doctests ran in 1.12s; merged doctests compilation took 1.12s
error: 4 targets failed:
    `-p crw-server --test api`
    `-p crw-server --test chaos`
    `-p crw-server --test mcp`
    `-p crw-server --test v2_api`</pre>
