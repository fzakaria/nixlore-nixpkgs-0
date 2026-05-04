From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-pkgs-forge: init at 0.4.0
Date: Mon, 04 May 2026 05:01:05 +0000
Message-ID: <516028.c4368390855@nixpkgs.nixlore.dev>
In-Reply-To: <516028@nixpkgs.nixlore.dev>
References: <516028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516028#issuecomment-4368390855
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 516028`
Commit: [`caaeb6519c946fcd91e948d70f43164875707dde`](https://github.com/NixOS/nixpkgs/commit/caaeb6519c946fcd91e948d70f43164875707dde) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/caaeb6519c946fcd91e948d70f43164875707dde..pull/516028/head))
Merge: [`7140834f6de1442f5256ec0780a8c71caa2f0396`](https://github.com/NixOS/nixpkgs/commit/7140834f6de1442f5256ec0780a8c71caa2f0396)

Logs: https://github.com/iamanaws/nixpkgs-review-gha/actions/runs/25301732613

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- git-pkgs-forge

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- git-pkgs-forge

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- git-pkgs-forge

---

Error logs: `x86_64-darwin`

git-pkgs-forge
<pre>testing.tRunner.func1.2({0x18d9a60, 0x1026f880e290})
	/nix/store/g0b45l45nlb1kqiywzja7fh49yn7lla5-go-1.26.2/share/go/src/testing/testing.go:1974 +0x232
testing.tRunner.func1()
	/nix/store/g0b45l45nlb1kqiywzja7fh49yn7lla5-go-1.26.2/share/go/src/testing/testing.go:1977 +0x349
panic({0x18d9a60?, 0x1026f880e290?})
	/nix/store/g0b45l45nlb1kqiywzja7fh49yn7lla5-go-1.26.2/share/go/src/runtime/panic.go:860 +0x13a
net/http/httptest.newLocalListener()
	/nix/store/g0b45l45nlb1kqiywzja7fh49yn7lla5-go-1.26.2/share/go/src/net/http/httptest/server.go:72 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/g0b45l45nlb1kqiywzja7fh49yn7lla5-go-1.26.2/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x196c540, 0x19686b0})
	/nix/store/g0b45l45nlb1kqiywzja7fh49yn7lla5-go-1.26.2/share/go/src/net/http/httptest/server.go:107 +0x25
github.com/git-pkgs/forge.TestDetectForgeTypeUsesProvidedClient(0x1026f8815b08)
	/nix/build/nix-25910-3313039532/source/forges_test.go:172 +0x39
testing.tRunner(0x1026f8815b08, 0x19685c0)
	/nix/store/g0b45l45nlb1kqiywzja7fh49yn7lla5-go-1.26.2/share/go/src/testing/testing.go:2036 +0xea
created by testing.(*T).Run in goroutine 1
	/nix/store/g0b45l45nlb1kqiywzja7fh49yn7lla5-go-1.26.2/share/go/src/testing/testing.go:2101 +0x4c5
FAIL	github.com/git-pkgs/forge	0.534s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- git-pkgs-forge

---

Error logs: `aarch64-darwin`

git-pkgs-forge
<pre>testing.tRunner.func1.2({0x10273f8e0, 0x1bb8cb9d0780})
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/testing/testing.go:1974 +0x1a0
testing.tRunner.func1()
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/testing/testing.go:1977 +0x318
panic({0x10273f8e0?, 0x1bb8cb9d0780?})
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/runtime/panic.go:860 +0x12c
net/http/httptest.newLocalListener()
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/net/http/httptest/server.go:72 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x1027d20a0, 0x1027ce210})
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/net/http/httptest/server.go:107 +0x28
github.com/git-pkgs/forge.TestDetectForgeTypeUsesProvidedClient(0x1bb8cba7e488)
	/nix/build/nix-27720-1646471128/source/forges_test.go:172 +0x38
testing.tRunner(0x1bb8cba7e488, 0x1027ce120)
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/testing/testing.go:2036 +0xc4
created by testing.(*T).Run in goroutine 1
	/nix/store/fkzywh7rg8lg1n2p0r161iqjwhz540wx-go-1.26.2/share/go/src/testing/testing.go:2101 +0x3a8
FAIL	github.com/git-pkgs/forge	0.036s
FAIL</pre>
