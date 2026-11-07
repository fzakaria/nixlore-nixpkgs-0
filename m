From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zvm: 0.9.4 -> 0.9.5
Date: Sat, 07 Nov 2026 02:42:09 +0000
Message-ID: <584248.c6701170065@nixpkgs.nixlore.dev>
In-Reply-To: <584248@nixpkgs.nixlore.dev>
References: <584248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584248#issuecomment-6701170065
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 584248`
Commit: `08f0ad0419fc1134d3fa6eae9311f9ff4db27d06`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- zvm

---

zvm
<pre>testing.tRunner.func1.2({0x1017c6768, 0x7e8c3f5a210})
	/nix/store/s5m10yz53f8778k4mi1irdqzy8iaqri1-go-1.27.3/share/go/src/testing/testing.go:2125 +0x1a0
testing.tRunner.func1()
	/nix/store/s5m10yz53f8778k4mi1irdqzy8iaqri1-go-1.27.3/share/go/src/testing/testing.go:2128 +0x2c8
panic({0x1017c6768?, 0x7e8c3f5a210?})
	/nix/store/s5m10yz53f8778k4mi1irdqzy8iaqri1-go-1.27.3/share/go/src/runtime/panic.go:859 +0x120
net/http/httptest.newLocalListener()
	/nix/store/s5m10yz53f8778k4mi1irdqzy8iaqri1-go-1.27.3/share/go/src/net/http/httptest/server.go:226 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/s5m10yz53f8778k4mi1irdqzy8iaqri1-go-1.27.3/share/go/src/net/http/httptest/server.go:284
net/http/httptest.NewServer({0x101847950, 0x10184f3a0})
	/nix/store/s5m10yz53f8778k4mi1irdqzy8iaqri1-go-1.27.3/share/go/src/net/http/httptest/server.go:267 +0x28
github.com/tristanisham/zvm.TestRunFallsBackToMinimumZigVersion(0x7e8c3f1a248)
	/nix/var/nix/builds/nix-34809-1739450057/source/main_test.go:159 +0x278
testing.tRunner(0x7e8c3f1a248, 0x10184f2c0)
	/nix/store/s5m10yz53f8778k4mi1irdqzy8iaqri1-go-1.27.3/share/go/src/testing/testing.go:2195 +0xc4
created by testing.(*T).Run in goroutine 1
	/nix/store/s5m10yz53f8778k4mi1irdqzy8iaqri1-go-1.27.3/share/go/src/testing/testing.go:2260 +0x3b8
FAIL	github.com/tristanisham/zvm	0.243s
FAIL</pre>
