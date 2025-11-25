From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] piko: init at 0.10.0
Date: Tue, 25 Nov 2025 19:09:03 +0000
Message-ID: <460880.c3577163717@nixpkgs.nixlore.dev>
In-Reply-To: <460880@nixpkgs.nixlore.dev>
References: <460880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460880#issuecomment-3577163717
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 460880`
Commit: [`1d76528db2a6a5573e1ce1d8f9914b254c54bdd8`](https://github.com/NixOS/nixpkgs/commit/1d76528db2a6a5573e1ce1d8f9914b254c54bdd8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1d76528db2a6a5573e1ce1d8f9914b254c54bdd8..pull/460880/head))
Merge: [`ae24c35effc595bd12cdfaef903624f8a28956a9`](https://github.com/NixOS/nixpkgs/commit/ae24c35effc595bd12cdfaef903624f8a28956a9)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/19680762731

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-460880-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/aw4x60yqn0w33xdwx5mlkhsaqc9yywmb-piko-0.8.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-460880-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/3xvz0d7zah6dsnxdgjh16nnpl3w7c4mm-piko-0.8.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- piko

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- piko

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- piko

---

Error logs: `x86_64-darwin`

piko
<pre>testing.tRunner.func1.2({0x1058cb1e0, 0xc000043190})
	/nix/store/1rqpvp45rl4sr1l0czrlbmv8jqj9sa7r-go-1.25.4/share/go/src/testing/testing.go:1872 +0x237
testing.tRunner.func1()
	/nix/store/1rqpvp45rl4sr1l0czrlbmv8jqj9sa7r-go-1.25.4/share/go/src/testing/testing.go:1875 +0x35b
panic({0x1058cb1e0?, 0xc000043190?})
	/nix/store/1rqpvp45rl4sr1l0czrlbmv8jqj9sa7r-go-1.25.4/share/go/src/runtime/panic.go:783 +0x132
net/http/httptest.newLocalListener()
	/nix/store/1rqpvp45rl4sr1l0czrlbmv8jqj9sa7r-go-1.25.4/share/go/src/net/http/httptest/server.go:71 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/1rqpvp45rl4sr1l0czrlbmv8jqj9sa7r-go-1.25.4/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x1059c1f40, 0xc000043150})
	/nix/store/1rqpvp45rl4sr1l0czrlbmv8jqj9sa7r-go-1.25.4/share/go/src/net/http/httptest/server.go:106 +0x25
github.com/andydunstall/piko/agent/reverseproxy.TestReverseProxy_Forward.func1(0xc0001a8c40)
	/nix/build/nix-13098-3742957055/source/agent/reverseproxy/reverseproxy_test.go:21 +0x85
testing.tRunner(0xc0001a8c40, 0x1059b7c80)
	/nix/store/1rqpvp45rl4sr1l0czrlbmv8jqj9sa7r-go-1.25.4/share/go/src/testing/testing.go:1934 +0xea
created by testing.(*T).Run in goroutine 7
	/nix/store/1rqpvp45rl4sr1l0czrlbmv8jqj9sa7r-go-1.25.4/share/go/src/testing/testing.go:1997 +0x465
FAIL	github.com/andydunstall/piko/agent/reverseproxy	1.555s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- piko

---

Error logs: `aarch64-darwin`

piko
<pre>testing.tRunner.func1.2({0x1034af0e0, 0x140001283d0})
	/nix/store/52f5kjcmgmvgrz3rij676b3rjmgg5l5g-go-1.25.4/share/go/src/testing/testing.go:1872 +0x190
testing.tRunner.func1()
	/nix/store/52f5kjcmgmvgrz3rij676b3rjmgg5l5g-go-1.25.4/share/go/src/testing/testing.go:1875 +0x31c
panic({0x1034af0e0?, 0x140001283d0?})
	/nix/store/52f5kjcmgmvgrz3rij676b3rjmgg5l5g-go-1.25.4/share/go/src/runtime/panic.go:783 +0x120
net/http/httptest.newLocalListener()
	/nix/store/52f5kjcmgmvgrz3rij676b3rjmgg5l5g-go-1.25.4/share/go/src/net/http/httptest/server.go:71 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/52f5kjcmgmvgrz3rij676b3rjmgg5l5g-go-1.25.4/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x1035a5bc0, 0x14000128390})
	/nix/store/52f5kjcmgmvgrz3rij676b3rjmgg5l5g-go-1.25.4/share/go/src/net/http/httptest/server.go:106 +0x28
github.com/andydunstall/piko/agent/reverseproxy.TestReverseProxy_Forward.func1(0x14000102700)
	/nix/build/nix-13435-69621025/source/agent/reverseproxy/reverseproxy_test.go:21 +0x7c
testing.tRunner(0x14000102700, 0x10359b920)
	/nix/store/52f5kjcmgmvgrz3rij676b3rjmgg5l5g-go-1.25.4/share/go/src/testing/testing.go:1934 +0xc8
created by testing.(*T).Run in goroutine 34
	/nix/store/52f5kjcmgmvgrz3rij676b3rjmgg5l5g-go-1.25.4/share/go/src/testing/testing.go:1997 +0x364
FAIL	github.com/andydunstall/piko/agent/reverseproxy	0.031s
FAIL</pre>
