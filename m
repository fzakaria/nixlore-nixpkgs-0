From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-town: fix darwin build
Date: Sat, 16 May 2026 13:25:39 +0000
Message-ID: <520895.c4466986848@nixpkgs.nixlore.dev>
In-Reply-To: <520895@nixpkgs.nixlore.dev>
References: <520895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520895#issuecomment-4466986848
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 520895`
Commit: `713b45c2a69cdeca28ecdee9bc1f48439b0b1ce6`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- git-town

---

Error logs: `x86_64-linux`

git-town
<pre>
goroutine 58 [running]:
testing.tRunner.func1.2({0x781aa0, 0xcc3c6bea060})
	/nix/store/dimnagks1qsp7180yw74z0npp7z2ihs3-go-1.26.2/share/go/src/testing/testing.go:1974 +0x232
testing.tRunner.func1()
	/nix/store/dimnagks1qsp7180yw74z0npp7z2ihs3-go-1.26.2/share/go/src/testing/testing.go:1977 +0x349
panic({0x781aa0?, 0xcc3c6bea060?})
	/nix/store/dimnagks1qsp7180yw74z0npp7z2ihs3-go-1.26.2/share/go/src/runtime/panic.go:860 +0x13a
github.com/git-town/git-town/v23/pkg/asserts.NoError(...)
	/build/source/pkg/asserts/no_error.go:5
github.com/git-town/git-town/v23/internal/test/commands.(*TestCommands).CreateChildBranch(0xcc3c73cef68, {0x7f19df, 0x7}, {0x7ef5a2?, 0x0?})
	/build/source/internal/test/commands/test_commands.go:208 +0x226
github.com/git-town/git-town/v23/internal/test/commands_test.TestTestCommands.func16(0xcc3c6b0a248)
	/build/source/internal/test/commands/test_commands_test.go:287 +0x77
testing.tRunner(0xcc3c6b0a248, 0x80ddc0)
	/nix/store/dimnagks1qsp7180yw74z0npp7z2ihs3-go-1.26.2/share/go/src/testing/testing.go:2036 +0xea
created by testing.(*T).Run in goroutine 18
	/nix/store/dimnagks1qsp7180yw74z0npp7z2ihs3-go-1.26.2/share/go/src/testing/testing.go:2101 +0x4c5
FAIL	github.com/git-town/git-town/v23/internal/test/commands	0.213s
FAIL</pre>
