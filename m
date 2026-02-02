From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailpit: 1.29.2 -> 1.29.3
Date: Mon, 02 Feb 2026 03:19:07 +0000
Message-ID: <483687.c3832693331@nixpkgs.nixlore.dev>
In-Reply-To: <483687@nixpkgs.nixlore.dev>
References: <483687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483687#issuecomment-3832693331
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 483687 --package mailpit --package mailpit.passthru.tests`
Commit: [`1e4bc4f69a3302ac41534808af1c53e8a6874cec`](https://github.com/NixOS/nixpkgs/commit/1e4bc4f69a3302ac41534808af1c53e8a6874cec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1e4bc4f69a3302ac41534808af1c53e8a6874cec..pull/483687/head))
Merge: [`248b808a1d944847a01710cc127f9e39a857812c`](https://github.com/NixOS/nixpkgs/commit/248b808a1d944847a01710cc127f9e39a857812c)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/21575727374

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- mailpit
- mailpit.passthru.tests.mailpit
- mailpit.passthru.tests.version

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- mailpit
- mailpit.passthru.tests.mailpit
- mailpit.passthru.tests.version

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- mailpit
- mailpit.passthru.tests.mailpit
- mailpit.passthru.tests.version

---

Error logs: `x86_64-darwin`

mailpit
<pre>created by testing.(*T).Run in goroutine 1
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/testing/testing.go:1997 +0x465

goroutine 6367808 [runnable]:
net.doBlockingWithCtx[...]({0x6064ab0, 0xc0003b3360}, {0xc0003a8b90, 0x9}, 0xc0003b4db0)
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/net/cgo_unix.go:71 +0x29a
net.cgoLookupIP({0x6064ab0, 0xc0003b3360}, {0x5e086e8, 0x3}, {0xc0003a8b90, 0x9})
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/net/cgo_unix.go:228 +0xa5
net.(*Resolver).lookupIP(0x6677be0, {0x6064ab0, 0xc0003b3360}, {0x5e086e8, 0x3}, {0xc0003a8b90, 0x9})
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/net/lookup_unix.go:64 +0xe5
net.init.func1({0x6064ab0?, 0xc0003b3360?}, 0x0?, {0x5e086e8?, 0x3?}, {0xc0003a8b90?, 0x0?})
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/net/hook.go:21 +0x37
net.(*Resolver).lookupIPAddr.func1()
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/net/lookup.go:335 +0x37
internal/singleflight.(*Group).doCall(0x6677bf0, 0xc0003b33b0, {0xc0003a8ba0, 0xd}, 0x6057d48?)
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/internal/singleflight/singleflight.go:93 +0x34
created by internal/singleflight.(*Group).DoChan in goroutine 33
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/internal/singleflight/singleflight.go:86 +0x2cf
FAIL	github.com/axllent/mailpit/internal/pop3	600.943s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- mailpit
- mailpit.passthru.tests.mailpit
- mailpit.passthru.tests.version

---

Error logs: `aarch64-darwin`

mailpit
<pre>created by testing.(*T).Run in goroutine 1
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/testing/testing.go:1997 +0x364

goroutine 17619865 [runnable]:
net.doBlockingWithCtx[...]({0x104aa7050, 0x14000367900}, {0x14000349af0, 0x9}, 0x1400036a690)
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/net/cgo_unix.go:71 +0x1e8
net.cgoLookupIP({0x104aa7050, 0x14000367900}, {0x10483a6a8, 0x3}, {0x14000349af0, 0x9})
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/net/cgo_unix.go:228 +0x9c
net.(*Resolver).lookupIP(0x10509dc00, {0x104aa7050, 0x14000367900}, {0x10483a6a8, 0x3}, {0x14000349af0, 0x9})
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/net/lookup_unix.go:64 +0xac
net.init.func1({0x104aa7050?, 0x14000367900?}, 0x1400050c070?, {0x10483a6a8?, 0x14000056798?}, {0x14000349af0?, 0x1400007c538?})
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/net/hook.go:21 +0x44
net.(*Resolver).lookupIPAddr.func1()
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/net/lookup.go:335 +0x38
internal/singleflight.(*Group).doCall(0x10509dc10, 0x14000367950, {0x14000349b00, 0xd}, 0x140003335e0?)
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/internal/singleflight/singleflight.go:93 +0x34
created by internal/singleflight.(*Group).DoChan in goroutine 7
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/internal/singleflight/singleflight.go:86 +0x33c
FAIL	github.com/axllent/mailpit/internal/pop3	600.030s
FAIL</pre>
