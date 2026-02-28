From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] mailpit: 1.28.3 -> 1.29.2
Date: Sat, 28 Feb 2026 07:47:02 +0000
Message-ID: <495117.c3976613032@nixpkgs.nixlore.dev>
In-Reply-To: <495117@nixpkgs.nixlore.dev>
References: <495117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495117#issuecomment-3976613032
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 495117 --package mailpit --package mailpit.passthru.tests`
Commit: [`b6b67fa84e55716f2cc280765ac296a450f7b4d4`](https://github.com/NixOS/nixpkgs/commit/b6b67fa84e55716f2cc280765ac296a450f7b4d4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b6b67fa84e55716f2cc280765ac296a450f7b4d4..pull/495117/head))
Merge: [`20cdafe1404a6b8cf97110bf162a64517e507075`](https://github.com/NixOS/nixpkgs/commit/20cdafe1404a6b8cf97110bf162a64517e507075)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/22516183011

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- mailpit
- mailpit.passthru.tests.mailpit
- mailpit.passthru.tests.version

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- mailpit
- mailpit.passthru.tests.mailpit
- mailpit.passthru.tests.version

---
### `x86_64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- mailpit
- mailpit.passthru.tests.mailpit
- mailpit.passthru.tests.version

---

Error logs: `x86_64-darwin`

mailpit
<pre>created by testing.(*T).Run in goroutine 1
	/nix/store/ll60ra7mmb89h2mcqm1x91zi54yidnrd-go-1.25.6/share/go/src/testing/testing.go:1997 +0x465

goroutine 7863793 [runnable]:
net.doBlockingWithCtx[...]({0x3ee13b0, 0xc0000d3900}, {0xc00052c540, 0x9}, 0xc0000d1bf0)
	/nix/store/ll60ra7mmb89h2mcqm1x91zi54yidnrd-go-1.25.6/share/go/src/net/cgo_unix.go:71 +0x29a
net.cgoLookupIP({0x3ee13b0, 0xc0000d3900}, {0x3c60228, 0x3}, {0xc00052c540, 0x9})
	/nix/store/ll60ra7mmb89h2mcqm1x91zi54yidnrd-go-1.25.6/share/go/src/net/cgo_unix.go:228 +0xa5
net.(*Resolver).lookupIP(0x4542260, {0x3ee13b0, 0xc0000d3900}, {0x3c60228, 0x3}, {0xc00052c540, 0x9})
	/nix/store/ll60ra7mmb89h2mcqm1x91zi54yidnrd-go-1.25.6/share/go/src/net/lookup_unix.go:64 +0xe5
net.init.func1({0x3ee13b0?, 0xc0000d3900?}, 0x3468f80?, {0x3c60228?, 0x3469040?}, {0xc00052c540?, 0x34690a0?})
	/nix/store/ll60ra7mmb89h2mcqm1x91zi54yidnrd-go-1.25.6/share/go/src/net/hook.go:21 +0x37
net.(*Resolver).lookupIPAddr.func1()
	/nix/store/ll60ra7mmb89h2mcqm1x91zi54yidnrd-go-1.25.6/share/go/src/net/lookup.go:335 +0x37
internal/singleflight.(*Group).doCall(0x4542270, 0xc0000d3950, {0xc00052c550, 0xd}, 0xc0004c6070?)
	/nix/store/ll60ra7mmb89h2mcqm1x91zi54yidnrd-go-1.25.6/share/go/src/internal/singleflight/singleflight.go:93 +0x34
created by internal/singleflight.(*Group).DoChan in goroutine 17
	/nix/store/ll60ra7mmb89h2mcqm1x91zi54yidnrd-go-1.25.6/share/go/src/internal/singleflight/singleflight.go:86 +0x2cf
FAIL	github.com/axllent/mailpit/internal/pop3	600.945s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- mailpit
- mailpit.passthru.tests.mailpit
- mailpit.passthru.tests.version

---

Error logs: `aarch64-darwin`

mailpit
<pre>created by testing.(*T).Run in goroutine 1
	/nix/store/rwzizip34lp556kmagcfw0fszch22x0k-go-1.25.6/share/go/src/testing/testing.go:1997 +0x364

goroutine 20062889 [runnable]:
net.doBlockingWithCtx[...]({0x103490950, 0x140003802d0}, {0x14000382080, 0x9}, 0x14000384270)
	/nix/store/rwzizip34lp556kmagcfw0fszch22x0k-go-1.25.6/share/go/src/net/cgo_unix.go:71 +0x1e8
net.cgoLookupIP({0x103490950, 0x140003802d0}, {0x103200408, 0x3}, {0x14000382080, 0x9})
	/nix/store/rwzizip34lp556kmagcfw0fszch22x0k-go-1.25.6/share/go/src/net/cgo_unix.go:228 +0x9c
net.(*Resolver).lookupIP(0x103ad22a0, {0x103490950, 0x140003802d0}, {0x103200408, 0x3}, {0x14000382080, 0x9})
	/nix/store/rwzizip34lp556kmagcfw0fszch22x0k-go-1.25.6/share/go/src/net/lookup_unix.go:64 +0xac
net.init.func1({0x103490950?, 0x140003802d0?}, 0x9?, {0x103200408?, 0x0?}, {0x14000382080?, 0x14000090538?})
	/nix/store/rwzizip34lp556kmagcfw0fszch22x0k-go-1.25.6/share/go/src/net/hook.go:21 +0x44
net.(*Resolver).lookupIPAddr.func1()
	/nix/store/rwzizip34lp556kmagcfw0fszch22x0k-go-1.25.6/share/go/src/net/lookup.go:335 +0x38
internal/singleflight.(*Group).doCall(0x103ad22b0, 0x14000380320, {0x14000382090, 0xd}, 0x1400021f7c0?)
	/nix/store/rwzizip34lp556kmagcfw0fszch22x0k-go-1.25.6/share/go/src/internal/singleflight/singleflight.go:93 +0x34
created by internal/singleflight.(*Group).DoChan in goroutine 20
	/nix/store/rwzizip34lp556kmagcfw0fszch22x0k-go-1.25.6/share/go/src/internal/singleflight/singleflight.go:86 +0x33c
FAIL	github.com/axllent/mailpit/internal/pop3	600.024s
FAIL</pre>
