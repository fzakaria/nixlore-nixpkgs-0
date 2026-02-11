From: "DaVinci42" <DaVinci42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grype: 0.105.0 -> 0.108.0
Date: Wed, 11 Feb 2026 13:26:43 +0000
Message-ID: <489377.c3884439495@nixpkgs.nixlore.dev>
In-Reply-To: <489377@nixpkgs.nixlore.dev>
References: <489377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489377#issuecomment-3884439495
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 489377`
Commit: [`7f3d74bc71fe298712afff1b1abf2a101d658f07`](https://github.com/NixOS/nixpkgs/commit/7f3d74bc71fe298712afff1b1abf2a101d658f07) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7f3d74bc71fe298712afff1b1abf2a101d658f07..pull/489377/head))
Merge: [`7b51fdc2a4a08a52ced0fc3c24d1897476022f58`](https://github.com/NixOS/nixpkgs/commit/7b51fdc2a4a08a52ced0fc3c24d1897476022f58)

Logs: https://github.com/DaVinci42/nixpkgs-review-gha/actions/runs/21906397143

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- grummage
- grummage.dist
- grype
- sbomnix
- sbomnix.dist

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- grummage
- grummage.dist
- grype
- sbomnix
- sbomnix.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- grummage
- grummage.dist
- grype
- sbomnix
- sbomnix.dist

---

Error logs: `x86_64-darwin`

grype
<pre>testing.tRunner.func1.2({0x103962960, 0xc0005ae5a0})
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/testing/testing.go:1872 +0x237
testing.tRunner.func1()
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/testing/testing.go:1875 +0x35b
panic({0x103962960?, 0xc0005ae5a0?})
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/runtime/panic.go:783 +0x132
net/http/httptest.newLocalListener()
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/net/http/httptest/server.go:71 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x103f4bc20, 0xc0001ba540})
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/net/http/httptest/server.go:106 +0x25
github.com/anchore/grype/cmd/grype/cli/commands.Test_ListingUserAgent.func1(0xc000485180)
	/nix/build/nix-9318-4233641821/source/cmd/grype/cli/commands/db_list_test.go:45 +0xd0
testing.tRunner(0xc000485180, 0x103f37288)
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/testing/testing.go:1934 +0xea
created by testing.(*T).Run in goroutine 14
	/nix/store/bwdahzajhqd5x14dbvkqww5f1wpsxif3-go-1.25.5/share/go/src/testing/testing.go:1997 +0x465
FAIL	github.com/anchore/grype/cmd/grype/cli/commands	3.529s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- grummage
- grummage.dist
- grype
- sbomnix
- sbomnix.dist

---

Error logs: `aarch64-darwin`

grype
<pre>testing.tRunner.func1.2({0x106cd04a0, 0x14000382f20})
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/testing/testing.go:1872 +0x190
testing.tRunner.func1()
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/testing/testing.go:1875 +0x31c
panic({0x106cd04a0?, 0x14000382f20?})
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/runtime/panic.go:783 +0x120
net/http/httptest.newLocalListener()
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/net/http/httptest/server.go:71 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x1072bcaa0, 0x14000139680})
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/net/http/httptest/server.go:106 +0x28
github.com/anchore/grype/cmd/grype/cli/commands.Test_ListingUserAgent.func1(0x14000505340)
	/nix/build/nix-5912-1440173811/source/cmd/grype/cli/commands/db_list_test.go:45 +0xb4
testing.tRunner(0x14000505340, 0x1072a8128)
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/testing/testing.go:1934 +0xc8
created by testing.(*T).Run in goroutine 14
	/nix/store/wh88zz6r1ihcp2mm7ys1f2anp8aga6n2-go-1.25.5/share/go/src/testing/testing.go:1997 +0x364
FAIL	github.com/anchore/grype/cmd/grype/cli/commands	0.064s
FAIL</pre>
