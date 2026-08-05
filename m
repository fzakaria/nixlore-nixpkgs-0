From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bootdev-cli: 1.29.6 -> 1.31.1
Date: Wed, 05 Aug 2026 18:15:14 +0000
Message-ID: <548721.c5195565820@nixpkgs.nixlore.dev>
In-Reply-To: <548721@nixpkgs.nixlore.dev>
References: <548721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548721#issuecomment-5195565820
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 548721`
Commit: `3be43ca5508e709e26ff871c7fbb9fd69654b2ca`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bootdev-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bootdev-cli

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- bootdev-cli

---

bootdev-cli
<pre>testing.tRunner.func1.2({0x103750700, 0x3cf643d9a250})
	/nix/store/8g06ffyaas333hzhsjcd50nqbsldqjhh-go-1.26.5/share/go/src/testing/testing.go:1974 +0x1a0
testing.tRunner.func1()
	/nix/store/8g06ffyaas333hzhsjcd50nqbsldqjhh-go-1.26.5/share/go/src/testing/testing.go:1977 +0x318
panic({0x103750700?, 0x3cf643d9a250?})
	/nix/store/8g06ffyaas333hzhsjcd50nqbsldqjhh-go-1.26.5/share/go/src/runtime/panic.go:860 +0x12c
net/http/httptest.newLocalListener()
	/nix/store/8g06ffyaas333hzhsjcd50nqbsldqjhh-go-1.26.5/share/go/src/net/http/httptest/server.go:72 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/8g06ffyaas333hzhsjcd50nqbsldqjhh-go-1.26.5/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x1037fdc80, 0x3cf643d9a210})
	/nix/store/8g06ffyaas333hzhsjcd50nqbsldqjhh-go-1.26.5/share/go/src/net/http/httptest/server.go:107 +0x28
github.com/bootdotdev/bootdev/checks.TestRunHTTPRequestInterpolatesRequestAndCapturesResponseVariables(0x3cf643da86c8)
	/nix/var/nix/builds/nix-26926-1299291379/source/checks/http_test.go:61 +0x78
testing.tRunner(0x3cf643da86c8, 0x1037f8c68)
	/nix/store/8g06ffyaas333hzhsjcd50nqbsldqjhh-go-1.26.5/share/go/src/testing/testing.go:2036 +0xc4
created by testing.(*T).Run in goroutine 1
	/nix/store/8g06ffyaas333hzhsjcd50nqbsldqjhh-go-1.26.5/share/go/src/testing/testing.go:2101 +0x3a8
FAIL	github.com/bootdotdev/bootdev/checks	0.446s
FAIL</pre>
