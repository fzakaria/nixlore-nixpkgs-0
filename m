From: "cvengler" <cvengler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soju: enable structuredAttrs
Date: Wed, 11 Nov 2026 10:20:00 +0000
Message-ID: <586663.r5857200322@nixpkgs.nixlore.dev>
In-Reply-To: <586663@nixpkgs.nixlore.dev>
References: <586663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586663#pullrequestreview-5857200322
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 586663`
Commit: `1177c1938fc8ecd2ccc42bd92f42a193b1002494`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- soju

---

soju
<pre>panic: Log in goroutine after TestServer_chatHistory/db has completed: user &quot;soju-test-user&quot;: upstream &quot;testnet&quot;: failed to write message: write tcp 127.0.0.1:49721-&gt;127.0.0.1:49720: write: broken pipe

goroutine 236 [running]:
testing.(*common).log(0x1fb83e68e008, {0x1fb83e54b290?, 0x1fb83e9da480?}, 0x0)
	/nix/store/0n6nm2j8ymbrnzb9kc5y5sar4d9vp93s-go-1.27.3/share/go/src/testing/testing.go:1123 +0x164
testing.(*common).Logf(0x1fb83e68e008, {0x1fb83e6281c0?, 0x102b975d7?}, {0x1fb83e9da480?, 0x1fb83e6281a0?, 0x1d?})
	/nix/store/0n6nm2j8ymbrnzb9kc5y5sar4d9vp93s-go-1.27.3/share/go/src/testing/testing.go:1345 +0x5c
codeberg.org/emersion/soju.testingLogger.Printf(...)
	/nix/var/nix/builds/nix-2201-3806852179/source/server_test.go:32
codeberg.org/emersion/soju.(*prefixLogger).Printf(0x1fb83e870ec0, {0x1fb83e6281a0, 0x1d}, {0x1fb83e9d2ea0, 0x2, 0x1029dc3b8?})
	/nix/var/nix/builds/nix-2201-3806852179/source/server.go:93 +0x138
codeberg.org/emersion/soju.(*prefixLogger).Printf(0x1fb83e870fa0, {0x102ba6eba, 0x1b}, {0x1fb83e60fb10, 0x1, 0xdf8475801?})
	/nix/var/nix/builds/nix-2201-3806852179/source/server.go:93 +0x138
codeberg.org/emersion/soju.newConn.func1()
	/nix/var/nix/builds/nix-2201-3806852179/source/conn.go:274 +0x2c0
created by codeberg.org/emersion/soju.newConn in goroutine 234
	/nix/var/nix/builds/nix-2201-3806852179/source/conn.go:250 +0x140
FAIL	codeberg.org/emersion/soju	0.764s
FAIL</pre>
