From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dontgo403: 1.0.2 -> 2.0.1
Date: Sun, 24 May 2026 18:30:29 +0000
Message-ID: <523709.c4529616930@nixpkgs.nixlore.dev>
In-Reply-To: <523709@nixpkgs.nixlore.dev>
References: <523709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523709#issuecomment-4529616930
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523709`
Commit: [`99f4af6b3582263d7c25aed8c5c203dcebc64b28`](https://github.com/NixOS/nixpkgs/commit/99f4af6b3582263d7c25aed8c5c203dcebc64b28) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/99f4af6b3582263d7c25aed8c5c203dcebc64b28..pull/523709/head))
Merge: [`27c990847b3b57e54117d91e2be29e9534a9f380`](https://github.com/NixOS/nixpkgs/commit/27c990847b3b57e54117d91e2be29e9534a9f380)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26369221380

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523709-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/pwa655s77m4571m4rnyfhpzfcw3ramxs-dontgo403-2.0.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523709-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/dcnyind9fp7cnj85p3055mhdsa6jvcr7-dontgo403-2.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dontgo403

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dontgo403

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- dontgo403

---

dontgo403
<pre>testing.tRunner.func1()
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/testing/testing.go:1977 +0x349
panic({0x605ca20?, 0x3b79eee2730?})
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/runtime/panic.go:860 +0x13a
net/http/httptest.newLocalListener()
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/net/http/httptest/server.go:72 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x60ff680, 0x3b79ef128c0})
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/net/http/httptest/server.go:107 +0x25
github.com/devploit/nomore403/cmd.testServer(0x595e8cc?, 0x0)
	/nix/build/nix-6743-375173527/source/cmd/bypass_test.go:23 +0xaa
github.com/devploit/nomore403/cmd.TestVerbTamperingSendsCorrectMethods(0x3b79ef64b48)
	/nix/build/nix-6743-375173527/source/cmd/bypass_test.go:95 +0x4b
testing.tRunner(0x3b79ef64b48, 0x60faf90)
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/testing/testing.go:2036 +0xea
created by testing.(*T).Run in goroutine 1
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/testing/testing.go:2101 +0x4c5
FAIL	github.com/devploit/nomore403/cmd	0.597s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- dontgo403

---

dontgo403
<pre>testing.tRunner.func1()
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:1977 +0x318
panic({0x1006cd8a0?, 0x361ec2c98730?})
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/runtime/panic.go:860 +0x12c
net/http/httptest.newLocalListener()
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/net/http/httptest/server.go:72 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x1007701c0, 0x361ec2cca8c0})
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/net/http/httptest/server.go:107 +0x28
github.com/devploit/nomore403/cmd.testServer(0x361ec2cb6ca8?, 0x0)
	/nix/build/nix-38083-370598151/source/cmd/bypass_test.go:23 +0xa8
github.com/devploit/nomore403/cmd.TestVerbTamperingSendsCorrectMethods(0x361ec2d1cb48)
	/nix/build/nix-38083-370598151/source/cmd/bypass_test.go:95 +0x3c
testing.tRunner(0x361ec2d1cb48, 0x10076baf0)
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:2036 +0xc4
created by testing.(*T).Run in goroutine 1
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:2101 +0x3a8
FAIL	github.com/devploit/nomore403/cmd	0.034s
FAIL</pre>
