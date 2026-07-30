From: "wrbbz" <wrbbz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mark: 16.6.0 -> 16.8.9
Date: Thu, 30 Jul 2026 08:51:11 +0000
Message-ID: <547161.c5128645889@nixpkgs.nixlore.dev>
In-Reply-To: <547161@nixpkgs.nixlore.dev>
References: <547161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547161#issuecomment-5128645889
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 547161`
Commit: `a71224d8074d780fec70c42fa33d12026cf3288e`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mark

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mark

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- mark

---

mark
<pre>testing.tRunner.func1.2({0x103279f60, 0x106896630190})
	/nix/store/naw4mj4s58ymzlc10a76y79m40w3wfpp-go-1.26.5/share/go/src/testing/testing.go:1974 +0x1a0
testing.tRunner.func1()
	/nix/store/naw4mj4s58ymzlc10a76y79m40w3wfpp-go-1.26.5/share/go/src/testing/testing.go:1977 +0x318
panic({0x103279f60?, 0x106896630190?})
	/nix/store/naw4mj4s58ymzlc10a76y79m40w3wfpp-go-1.26.5/share/go/src/runtime/panic.go:860 +0x12c
net/http/httptest.newLocalListener()
	/nix/store/naw4mj4s58ymzlc10a76y79m40w3wfpp-go-1.26.5/share/go/src/net/http/httptest/server.go:72 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/naw4mj4s58ymzlc10a76y79m40w3wfpp-go-1.26.5/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x1033096e0, 0x106896630150})
	/nix/store/naw4mj4s58ymzlc10a76y79m40w3wfpp-go-1.26.5/share/go/src/net/http/httptest/server.go:107 +0x28
github.com/kovetskiy/mark/v16/confluence.TestPageCacheFindPageMissAndHit(0x106896754008)
	/nix/var/nix/builds/nix-56834-2071486852/source/confluence/api_test.go:82 +0x84
testing.tRunner(0x106896754008, 0x103305660)
	/nix/store/naw4mj4s58ymzlc10a76y79m40w3wfpp-go-1.26.5/share/go/src/testing/testing.go:2036 +0xc4
created by testing.(*T).Run in goroutine 1
	/nix/store/naw4mj4s58ymzlc10a76y79m40w3wfpp-go-1.26.5/share/go/src/testing/testing.go:2101 +0x3a8
FAIL	github.com/kovetskiy/mark/v16/confluence	0.354s
FAIL</pre>
