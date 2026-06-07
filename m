From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] traceway-cli: init at 1.8.14
Date: Sun, 07 Jun 2026 17:38:00 +0000
Message-ID: <528966.c4643425743@nixpkgs.nixlore.dev>
In-Reply-To: <528966@nixpkgs.nixlore.dev>
References: <528966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528966#issuecomment-4643425743
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528966`
Commit: [`35f3d81dce5b19d757b257bf641daca75601233d`](https://github.com/NixOS/nixpkgs/commit/35f3d81dce5b19d757b257bf641daca75601233d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/35f3d81dce5b19d757b257bf641daca75601233d..pull/528966/head))
Merge: [`abefe5326714d0e588aaa1a70eb687eddf5bb477`](https://github.com/NixOS/nixpkgs/commit/abefe5326714d0e588aaa1a70eb687eddf5bb477)

Logs: https://github.com/tomasriveral/nixpkgs-review-gha/actions/runs/27099719595

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- traceway

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- traceway

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- traceway

---

traceway
<pre>testing.tRunner.func1.2({0x45b15e0, 0x34be7f6d04a0})
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/testing/testing.go:1974 +0x232
testing.tRunner.func1()
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/testing/testing.go:1977 +0x349
panic({0x45b15e0?, 0x34be7f6d04a0?})
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/runtime/panic.go:860 +0x13a
net/http/httptest.newLocalListener()
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/net/http/httptest/server.go:72 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x4648580, 0x4643fa0})
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/net/http/httptest/server.go:107 +0x25
github.com/tracewayapp/traceway/cli/cmd/traceway.TestEndpointsList_table(0x34be7f74e908)
	/nix/build/nix-7067-398685347/source/cli/cmd/traceway/endpoints_test.go:11 +0x39
testing.tRunner(0x34be7f74e908, 0x4643cf8)
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/testing/testing.go:2036 +0xea
created by testing.(*T).Run in goroutine 1
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/testing/testing.go:2101 +0x4c5
FAIL	github.com/tracewayapp/traceway/cli/cmd/traceway	0.688s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- traceway

---

traceway
<pre>testing.tRunner.func1.2({0x1050f2460, 0x4fa3bdea04a0})
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:1974 +0x1a0
testing.tRunner.func1()
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:1977 +0x318
panic({0x1050f2460?, 0x4fa3bdea04a0?})
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/runtime/panic.go:860 +0x12c
net/http/httptest.newLocalListener()
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/net/http/httptest/server.go:72 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x1051890c0, 0x105184b00})
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/net/http/httptest/server.go:107 +0x28
github.com/tracewayapp/traceway/cli/cmd/traceway.TestEndpointsList_table(0x4fa3bdfa0908)
	/nix/build/nix-12399-2997786509/source/cli/cmd/traceway/endpoints_test.go:11 +0x3c
testing.tRunner(0x4fa3bdfa0908, 0x105184858)
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:2036 +0xc4
created by testing.(*T).Run in goroutine 1
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:2101 +0x3a8
FAIL	github.com/tracewayapp/traceway/cli/cmd/traceway	0.021s
FAIL</pre>
