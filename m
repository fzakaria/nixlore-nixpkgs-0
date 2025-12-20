From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steampipe: 2.3.2 -> 2.3.4
Date: Sat, 20 Dec 2025 19:59:17 +0000
Message-ID: <471530.c3678072660@nixpkgs.nixlore.dev>
In-Reply-To: <471530@nixpkgs.nixlore.dev>
References: <471530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471530#issuecomment-3678072660
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 471530`
Commit: [`f4a4e37f3a5f470118533eabb639f938a378f30d`](https://github.com/NixOS/nixpkgs/commit/f4a4e37f3a5f470118533eabb639f938a378f30d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f4a4e37f3a5f470118533eabb639f938a378f30d..pull/471530/head))
Merge: [`19a4e2241a6076b2d0f86cf7ccbc90995edfc72b`](https://github.com/NixOS/nixpkgs/commit/19a4e2241a6076b2d0f86cf7ccbc90995edfc72b)

Logs: https://github.com/anthonyroussel/nixpkgs-review-gha/actions/runs/20399188383

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- steampipe

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- steampipe

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- steampipe

---

Error logs: `x86_64-darwin`

steampipe
<pre>testing.tRunner.func1.2({0x3875460, 0xc0009123c0})
	/nix/store/1rqpvp45rl4sr1l0czrlbmv8jqj9sa7r-go-1.25.4/share/go/src/testing/testing.go:1872 +0x237
testing.tRunner.func1()
	/nix/store/1rqpvp45rl4sr1l0czrlbmv8jqj9sa7r-go-1.25.4/share/go/src/testing/testing.go:1875 +0x35b
panic({0x3875460?, 0xc0009123c0?})
	/nix/store/1rqpvp45rl4sr1l0czrlbmv8jqj9sa7r-go-1.25.4/share/go/src/runtime/panic.go:783 +0x132
net/http/httptest.newLocalListener()
	/nix/store/1rqpvp45rl4sr1l0czrlbmv8jqj9sa7r-go-1.25.4/share/go/src/net/http/httptest/server.go:71 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/1rqpvp45rl4sr1l0czrlbmv8jqj9sa7r-go-1.25.4/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x3d2d400, 0x3d1f7c8})
	/nix/store/1rqpvp45rl4sr1l0czrlbmv8jqj9sa7r-go-1.25.4/share/go/src/net/http/httptest/server.go:106 +0x25
github.com/turbot/steampipe/v2/pkg/task.TestVersionCheckerTimeout.func1(0xc00091ddc0)
	/nix/build/nix-60027-3504684320/source/pkg/task/version_checker_test.go:17 +0x36
testing.tRunner(0xc00091ddc0, 0x3d1f7c0)
	/nix/store/1rqpvp45rl4sr1l0czrlbmv8jqj9sa7r-go-1.25.4/share/go/src/testing/testing.go:1934 +0xea
created by testing.(*T).Run in goroutine 68
	/nix/store/1rqpvp45rl4sr1l0czrlbmv8jqj9sa7r-go-1.25.4/share/go/src/testing/testing.go:1997 +0x465
FAIL	github.com/turbot/steampipe/v2/pkg/task	2.411s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- steampipe

---

Error logs: `aarch64-darwin`

steampipe
<pre>testing.tRunner.func1.2({0x1062e2360, 0x140007125d0})
	/nix/store/52f5kjcmgmvgrz3rij676b3rjmgg5l5g-go-1.25.4/share/go/src/testing/testing.go:1872 +0x190
testing.tRunner.func1()
	/nix/store/52f5kjcmgmvgrz3rij676b3rjmgg5l5g-go-1.25.4/share/go/src/testing/testing.go:1875 +0x31c
panic({0x1062e2360?, 0x140007125d0?})
	/nix/store/52f5kjcmgmvgrz3rij676b3rjmgg5l5g-go-1.25.4/share/go/src/runtime/panic.go:783 +0x120
net/http/httptest.newLocalListener()
	/nix/store/52f5kjcmgmvgrz3rij676b3rjmgg5l5g-go-1.25.4/share/go/src/net/http/httptest/server.go:71 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/52f5kjcmgmvgrz3rij676b3rjmgg5l5g-go-1.25.4/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x10679a080, 0x10678c468})
	/nix/store/52f5kjcmgmvgrz3rij676b3rjmgg5l5g-go-1.25.4/share/go/src/net/http/httptest/server.go:106 +0x28
github.com/turbot/steampipe/v2/pkg/task.TestVersionCheckerTimeout.func1(0x140007416c0)
	/nix/build/nix-16499-1404171464/source/pkg/task/version_checker_test.go:17 +0x38
testing.tRunner(0x140007416c0, 0x10678c460)
	/nix/store/52f5kjcmgmvgrz3rij676b3rjmgg5l5g-go-1.25.4/share/go/src/testing/testing.go:1934 +0xc8
created by testing.(*T).Run in goroutine 83
	/nix/store/52f5kjcmgmvgrz3rij676b3rjmgg5l5g-go-1.25.4/share/go/src/testing/testing.go:1997 +0x364
FAIL	github.com/turbot/steampipe/v2/pkg/task	0.448s
FAIL</pre>
