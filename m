From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailpit: 1.29.2 -> 1.29.3
Date: Tue, 27 Jan 2026 12:30:29 +0000
Message-ID: <483687.c3804964101@nixpkgs.nixlore.dev>
In-Reply-To: <483687@nixpkgs.nixlore.dev>
References: <483687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483687#issuecomment-3804964101
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 483687`
Commit: [`4cb1ffc1cd95b6a6cc56d63cdf2a50bb7fe34042`](https://github.com/NixOS/nixpkgs/commit/4cb1ffc1cd95b6a6cc56d63cdf2a50bb7fe34042) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4cb1ffc1cd95b6a6cc56d63cdf2a50bb7fe34042..pull/483687/head))
Merge: [`2244d8ccca4e80c612536967522ad7f3864ba417`](https://github.com/NixOS/nixpkgs/commit/2244d8ccca4e80c612536967522ad7f3864ba417)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/21396603258

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mailpit

---
### `aarch64-linux`

  :x: 1 package failed to build:

- mailpit

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mailpit

---

Error logs: `x86_64-darwin`

mailpit
<pre>created by internal/singleflight.(*Group).DoChan in goroutine 17
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/internal/singleflight/singleflight.go:86 +0x2cf

goroutine 6412592 [runnable]:
syscall.syscall6(0xa?, 0x9?, 0x1?, 0xc000331910?, 0x64dd500?, 0xc00045c618?, 0x55a40c5?)
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/runtime/sys_darwin.go:60 +0x78
internal/syscall/unix.Getaddrinfo(0xc0003318f0?, 0x9?, 0xc0003318b0?, 0x9?)
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/internal/syscall/unix/net_darwin.go:47 +0x49
net._C_getaddrinfo(...)
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/net/cgo_unix_syscall.go:69
net.cgoLookupHostIP({0x5ca3288?, 0x574625c?}, {0xc0003318f0, 0x9})
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/net/cgo_unix.go:174 +0x1f4
net.cgoLookupIP.func1()
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/net/cgo_unix.go:229 +0x25
net.doBlockingWithCtx[...].func1()
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/net/cgo_unix.go:67 +0x56
created by net.doBlockingWithCtx[...] in goroutine 6412591
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/net/cgo_unix.go:64 +0x210
FAIL	github.com/axllent/mailpit/internal/pop3	600.972s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mailpit

---

Error logs: `aarch64-darwin`

mailpit
<pre>created by testing.(*T).Run in goroutine 1
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/testing/testing.go:1997 +0x364

goroutine 17920088 [runnable]:
net.doBlockingWithCtx[...]({0x10517efd0, 0x140003146e0}, {0x1400057b260, 0x9}, 0x14000305b30)
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/net/cgo_unix.go:71 +0x1e8
net.cgoLookupIP({0x10517efd0, 0x140003146e0}, {0x104f12328, 0x3}, {0x1400057b260, 0x9})
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/net/cgo_unix.go:228 +0x9c
net.(*Resolver).lookupIP(0x10576dc40, {0x10517efd0, 0x140003146e0}, {0x104f12328, 0x3}, {0x1400057b260, 0x9})
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/net/lookup_unix.go:64 +0xac
net.init.func1({0x10517efd0?, 0x140003146e0?}, 0x105106c00?, {0x104f12328?, 0x1400030ff98?}, {0x1400057b260?, 0x140002ec458?})
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/net/hook.go:21 +0x44
net.(*Resolver).lookupIPAddr.func1()
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/net/lookup.go:335 +0x38
internal/singleflight.(*Group).doCall(0x10576dc50, 0x14000314730, {0x1400057b270, 0xd}, 0x14000587a40?)
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/internal/singleflight/singleflight.go:93 +0x34
created by internal/singleflight.(*Group).DoChan in goroutine 18
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/internal/singleflight/singleflight.go:86 +0x33c
FAIL	github.com/axllent/mailpit/internal/pop3	600.045s
FAIL</pre>
