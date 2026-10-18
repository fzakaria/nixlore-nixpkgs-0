From: "matshch" <matshch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desync: 1.1.4 -> 1.1.5
Date: Sun, 18 Oct 2026 03:30:50 +0000
Message-ID: <575318.c6245209684@nixpkgs.nixlore.dev>
In-Reply-To: <575318@nixpkgs.nixlore.dev>
References: <575318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575318#issuecomment-6245209684
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575318`
Commit: `b75eaf4454b3066025af9f565df4bda2edb5844d`

---
### `x86_64-linux`

  ✅ 1 package built:

- desync

---
### `aarch64-linux`

  ✅ 1 package built:

- desync

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- desync

---

desync
<pre>        	            	runtime.goexit
        	            		/nix/store/r974sx9m1635ajfp7yx5vyxg4bczd218-go-1.26.9/share/go/src/runtime/asm_arm64.s:1447
        	            	http://127.0.0.1:52270/
        	            	github.com/folbricht/desync.StoreRouter.GetChunk
        	            		/nix/var/nix/builds/nix-19685-2096641807/source/storerouter.go:34
        	            	github.com/folbricht/desync.writeChunk
        	            		/nix/var/nix/builds/nix-19685-2096641807/source/assemble.go:66
        	            	github.com/folbricht/desync.AssembleFile.func1
        	            		/nix/var/nix/builds/nix-19685-2096641807/source/assemble.go:249
        	            	golang.org/x/sync/errgroup.(*Group).Go.func1
        	            		/nix/var/nix/builds/nix-19685-2096641807/source/vendor/golang.org/x/sync/errgroup/errgroup.go:93
        	            	runtime.goexit
        	            		/nix/store/r974sx9m1635ajfp7yx5vyxg4bczd218-go-1.26.9/share/go/src/runtime/asm_arm64.s:1447
        	Test:       	TestExtractAdaptiveNextToFixedStore
failed to retrieve index blob1: reading index: unsupported header type 805c6da5be0bfed6
Error: chunk id 0589328ff916d08f5fe59a9aa0731571448e91341f37ca5484a85b9f0af14de3 does not match its hash 0b2a199263ffb2600b6f8be2e03b7439ffb0ad05a00b867f427a716e3e386c2d
Error: seed index for testdata/blob1 doesn&#x27;t match its data
FAIL
FAIL	github.com/folbricht/desync/cmd/desync	413.815s
FAIL</pre>
