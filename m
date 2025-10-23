From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniflux: 2.2.13 -> 2.2.14
Date: Thu, 23 Oct 2025 16:04:56 +0000
Message-ID: <454793.c3437844153@nixpkgs.nixlore.dev>
In-Reply-To: <454793@nixpkgs.nixlore.dev>
References: <454793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454793#issuecomment-3437844153
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454793`
Commit: [`9efefa23703b7b2f2e2c95c2e3ef738666403ab2`](https://github.com/NixOS/nixpkgs/commit/9efefa23703b7b2f2e2c95c2e3ef738666403ab2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9efefa23703b7b2f2e2c95c2e3ef738666403ab2..pull/454793/head))
Merge: [`f7a4f279780a7dd017e1e119e12de18ab66781f2`](https://github.com/NixOS/nixpkgs/commit/f7a4f279780a7dd017e1e119e12de18ab66781f2)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18752614755

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- miniflux

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- miniflux

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- miniflux

---

Error logs: `x86_64-darwin`

miniflux
<pre>testing.tRunner.func1.2({0x1a153e0, 0xc0000324b0})
	/nix/store/xvwacgkf3x446qq3mdsh3v13f8935wa3-go-1.25.2/share/go/src/testing/testing.go:1872 +0x237
testing.tRunner.func1()
	/nix/store/xvwacgkf3x446qq3mdsh3v13f8935wa3-go-1.25.2/share/go/src/testing/testing.go:1875 +0x35b
panic({0x1a153e0?, 0xc0000324b0?})
	/nix/store/xvwacgkf3x446qq3mdsh3v13f8935wa3-go-1.25.2/share/go/src/runtime/panic.go:783 +0x132
net/http/httptest.newLocalListener()
	/nix/store/xvwacgkf3x446qq3mdsh3v13f8935wa3-go-1.25.2/share/go/src/net/http/httptest/server.go:71 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/xvwacgkf3x446qq3mdsh3v13f8935wa3-go-1.25.2/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x1a99820, 0xc0000323f0})
	/nix/store/xvwacgkf3x446qq3mdsh3v13f8935wa3-go-1.25.2/share/go/src/net/http/httptest/server.go:106 +0x25
miniflux.app/v2/internal/integration/linktaco.TestCreateBookmark.func10(0xc000003dc0)
	/nix/build/nix-10249-1290733802/source/internal/integration/linktaco/linktaco_test.go:242 +0x6a
testing.tRunner(0xc000003dc0, 0xc000032440)
	/nix/store/xvwacgkf3x446qq3mdsh3v13f8935wa3-go-1.25.2/share/go/src/testing/testing.go:1934 +0xea
created by testing.(*T).Run in goroutine 7
	/nix/store/xvwacgkf3x446qq3mdsh3v13f8935wa3-go-1.25.2/share/go/src/testing/testing.go:1997 +0x465
FAIL	miniflux.app/v2/internal/integration/linktaco	0.590s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- miniflux

---

Error logs: `aarch64-darwin`

miniflux
<pre>testing.tRunner.func1.2({0x10096e2a0, 0x140000304b0})
	/nix/store/nkhf1yv637cp91y79zap7jxmm98v8pvj-go-1.25.2/share/go/src/testing/testing.go:1872 +0x190
testing.tRunner.func1()
	/nix/store/nkhf1yv637cp91y79zap7jxmm98v8pvj-go-1.25.2/share/go/src/testing/testing.go:1875 +0x31c
panic({0x10096e2a0?, 0x140000304b0?})
	/nix/store/nkhf1yv637cp91y79zap7jxmm98v8pvj-go-1.25.2/share/go/src/runtime/panic.go:783 +0x120
net/http/httptest.newLocalListener()
	/nix/store/nkhf1yv637cp91y79zap7jxmm98v8pvj-go-1.25.2/share/go/src/net/http/httptest/server.go:71 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/nkhf1yv637cp91y79zap7jxmm98v8pvj-go-1.25.2/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x1009f2480, 0x140000303f0})
	/nix/store/nkhf1yv637cp91y79zap7jxmm98v8pvj-go-1.25.2/share/go/src/net/http/httptest/server.go:106 +0x28
miniflux.app/v2/internal/integration/linktaco.TestCreateBookmark.func10(0x14000003c00)
	/nix/build/nix-7531-1901000099/source/internal/integration/linktaco/linktaco_test.go:242 +0x5c
testing.tRunner(0x14000003c00, 0x14000030440)
	/nix/store/nkhf1yv637cp91y79zap7jxmm98v8pvj-go-1.25.2/share/go/src/testing/testing.go:1934 +0xc8
created by testing.(*T).Run in goroutine 7
	/nix/store/nkhf1yv637cp91y79zap7jxmm98v8pvj-go-1.25.2/share/go/src/testing/testing.go:1997 +0x364
FAIL	miniflux.app/v2/internal/integration/linktaco	0.026s
FAIL</pre>
