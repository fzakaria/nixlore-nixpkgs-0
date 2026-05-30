From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] piko: init at 0.10.0
Date: Sat, 30 May 2026 02:35:07 +0000
Message-ID: <460880.c4581367513@nixpkgs.nixlore.dev>
In-Reply-To: <460880@nixpkgs.nixlore.dev>
References: <460880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460880#issuecomment-4581367513
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 460880`
Commit: [`5d1508cf5b41a180a3aa48e76ff9a170869e0eee`](https://github.com/NixOS/nixpkgs/commit/5d1508cf5b41a180a3aa48e76ff9a170869e0eee) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5d1508cf5b41a180a3aa48e76ff9a170869e0eee..pull/460880/head))
Merge: [`9a35ff779849c2d1bea15919700b167bfbf7faf2`](https://github.com/NixOS/nixpkgs/commit/9a35ff779849c2d1bea15919700b167bfbf7faf2)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/26672024442

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-460880-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/85ij5752kwcqjyhxg5mgfbchdzdzgwxa-piko-0.10.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-460880-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/mjf35478biwz1xa2p9l1rzcb5djrdcsk-piko-0.10.0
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
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- piko

---

Error logs: `aarch64-darwin`

piko
<pre>testing.tRunner.func1.2({0x1052458a0, 0x14d62669a3c0})
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:1974 +0x1a0
testing.tRunner.func1()
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:1977 +0x318
panic({0x1052458a0?, 0x14d62669a3c0?})
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/runtime/panic.go:860 +0x12c
net/http/httptest.newLocalListener()
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/net/http/httptest/server.go:72 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x105378ea0, 0x14d62669a380})
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/net/http/httptest/server.go:107 +0x28
github.com/andydunstall/piko/agent/reverseproxy.TestReverseProxy_Forward.func1(0x14d6266d8488)
	/nix/build/nix-34615-3577881494/source/agent/reverseproxy/reverseproxy_test.go:21 +0x78
testing.tRunner(0x14d6266d8488, 0x10536d610)
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:2036 +0xc4
created by testing.(*T).Run in goroutine 34
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:2101 +0x3a8
FAIL	github.com/andydunstall/piko/agent/reverseproxy	0.045s
FAIL</pre>
