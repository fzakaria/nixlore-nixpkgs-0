From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-town: fix darwin build
Date: Sat, 16 May 2026 13:33:59 +0000
Message-ID: <520895.c4467005343@nixpkgs.nixlore.dev>
In-Reply-To: <520895@nixpkgs.nixlore.dev>
References: <520895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520895#issuecomment-4467005343
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 520895`
Commit: `713b45c2a69cdeca28ecdee9bc1f48439b0b1ce6`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- git-town

---

Error logs: `aarch64-darwin`

git-town
<pre>
goroutine 63 [running]:
testing.tRunner.func1.2({0x100f76e40, 0x1e6a240e8400})
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/testing/testing.go:1974 +0x1a0
testing.tRunner.func1()
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/testing/testing.go:1977 +0x318
panic({0x100f76e40?, 0x1e6a240e8400?})
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/runtime/panic.go:860 +0x12c
github.com/git-town/git-town/v23/pkg/asserts.NoError(...)
	/nix/var/nix/b/0qh7qa310g3y0jqd8mg441vbdr/source/pkg/asserts/no_error.go:5
github.com/git-town/git-town/v23/internal/test/commands.(*TestCommands).CreateChildBranch(0x1e6a2437af60, {0x100c008b2, 0x7}, {0x100bfe486?, 0x0?})
	/nix/var/nix/b/0qh7qa310g3y0jqd8mg441vbdr/source/internal/test/commands/test_commands.go:208 +0x1bc
github.com/git-town/git-town/v23/internal/test/commands_test.TestTestCommands.func16(0x1e6a23f60fc8)
	/nix/var/nix/b/0qh7qa310g3y0jqd8mg441vbdr/source/internal/test/commands/test_commands_test.go:287 +0x88
testing.tRunner(0x1e6a23f60fc8, 0x100fe4c78)
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/testing/testing.go:2036 +0xc4
created by testing.(*T).Run in goroutine 38
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/testing/testing.go:2101 +0x3a8
FAIL	github.com/git-town/git-town/v23/internal/test/commands	2.231s
FAIL</pre>
