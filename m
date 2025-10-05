From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coroot: 1.11.4 -> 1.14.6
Date: Sun, 05 Oct 2025 22:00:55 +0000
Message-ID: <446913.c3369361198@nixpkgs.nixlore.dev>
In-Reply-To: <446913@nixpkgs.nixlore.dev>
References: <446913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446913#issuecomment-3369361198
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 446913`
Commit: [`4154d57b6769783d375d87827392eace8b68fadc`](https://github.com/NixOS/nixpkgs/commit/4154d57b6769783d375d87827392eace8b68fadc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4154d57b6769783d375d87827392eace8b68fadc..pull/446913/head))
Merge: [`7ca95d6f7159e6d93c18b6e7d444cffe6a7fd583`](https://github.com/NixOS/nixpkgs/commit/7ca95d6f7159e6d93c18b6e7d444cffe6a7fd583)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18264055503

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- coroot

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- coroot

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- coroot

---

Error logs: `x86_64-darwin`

coroot
<pre>testing.tRunner.func1.2({0x24b3a20, 0xc000048710})
	/nix/store/q2xylk8h3kbfajhw2lpdmyzyyqgqx8fl-go-1.25.1/share/go/src/testing/testing.go:1872 +0x237
testing.tRunner.func1()
	/nix/store/q2xylk8h3kbfajhw2lpdmyzyyqgqx8fl-go-1.25.1/share/go/src/testing/testing.go:1875 +0x35b
panic({0x24b3a20?, 0xc000048710?})
	/nix/store/q2xylk8h3kbfajhw2lpdmyzyyqgqx8fl-go-1.25.1/share/go/src/runtime/panic.go:783 +0x132
net/http/httptest.newLocalListener()
	/nix/store/q2xylk8h3kbfajhw2lpdmyzyyqgqx8fl-go-1.25.1/share/go/src/net/http/httptest/server.go:71 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/q2xylk8h3kbfajhw2lpdmyzyyqgqx8fl-go-1.25.1/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x25c3b40, 0xc000020a40})
	/nix/store/q2xylk8h3kbfajhw2lpdmyzyyqgqx8fl-go-1.25.1/share/go/src/net/http/httptest/server.go:106 +0x25
github.com/coroot/coroot/prom.TestQueryRange(0xc000003a40)
	/nix/build/nix-35771-1335720226/source/prom/client_test.go:35 +0xb0
testing.tRunner(0xc000003a40, 0x25bbf48)
	/nix/store/q2xylk8h3kbfajhw2lpdmyzyyqgqx8fl-go-1.25.1/share/go/src/testing/testing.go:1934 +0xea
created by testing.(*T).Run in goroutine 1
	/nix/store/q2xylk8h3kbfajhw2lpdmyzyyqgqx8fl-go-1.25.1/share/go/src/testing/testing.go:1997 +0x465
FAIL	github.com/coroot/coroot/prom	0.844s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- coroot

---

Error logs: `aarch64-darwin`

coroot
<pre>testing.tRunner.func1.2({0x1007ce8e0, 0x14000047400})
	/nix/store/mkdfnr1nkfj2kznxyag9pypbxp3wqqdv-go-1.25.1/share/go/src/testing/testing.go:1872 +0x190
testing.tRunner.func1()
	/nix/store/mkdfnr1nkfj2kznxyag9pypbxp3wqqdv-go-1.25.1/share/go/src/testing/testing.go:1875 +0x31c
panic({0x1007ce8e0?, 0x14000047400?})
	/nix/store/mkdfnr1nkfj2kznxyag9pypbxp3wqqdv-go-1.25.1/share/go/src/runtime/panic.go:783 +0x120
net/http/httptest.newLocalListener()
	/nix/store/mkdfnr1nkfj2kznxyag9pypbxp3wqqdv-go-1.25.1/share/go/src/net/http/httptest/server.go:71 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/mkdfnr1nkfj2kznxyag9pypbxp3wqqdv-go-1.25.1/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x1008de7a0, 0x1400001fcc0})
	/nix/store/mkdfnr1nkfj2kznxyag9pypbxp3wqqdv-go-1.25.1/share/go/src/net/http/httptest/server.go:106 +0x28
github.com/coroot/coroot/prom.TestQueryRange(0x1400017c8c0)
	/nix/build/nix-26705-1740027644/source/prom/client_test.go:35 +0xa4
testing.tRunner(0x1400017c8c0, 0x1008d6ba8)
	/nix/store/mkdfnr1nkfj2kznxyag9pypbxp3wqqdv-go-1.25.1/share/go/src/testing/testing.go:1934 +0xc8
created by testing.(*T).Run in goroutine 1
	/nix/store/mkdfnr1nkfj2kznxyag9pypbxp3wqqdv-go-1.25.1/share/go/src/testing/testing.go:1997 +0x364
FAIL	github.com/coroot/coroot/prom	0.041s
FAIL</pre>
