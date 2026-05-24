From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-sso-cli: 2.1.0 -> 2.2.4
Date: Sun, 24 May 2026 16:27:00 +0000
Message-ID: <522281.c4529336931@nixpkgs.nixlore.dev>
In-Reply-To: <522281@nixpkgs.nixlore.dev>
References: <522281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522281#issuecomment-4529336931
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522281`
Commit: [`05b9c42da1e6f591168766410f95c7d6a1bae77a`](https://github.com/NixOS/nixpkgs/commit/05b9c42da1e6f591168766410f95c7d6a1bae77a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/05b9c42da1e6f591168766410f95c7d6a1bae77a..pull/522281/head))
Merge: [`3fae6187525a7affeab16cd91ac3d6adc5e271f9`](https://github.com/NixOS/nixpkgs/commit/3fae6187525a7affeab16cd91ac3d6adc5e271f9)

Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/26366376860

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522281-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/mjmrqs1ihgvjajb6v6pja7vzqfciaarw-aws-sso-cli-2.2.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522281-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/rx9y4lzz02xfms7dmv0dcwgbcml30872-aws-sso-cli-2.2.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- aws-sso-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- aws-sso-cli

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- aws-sso-cli

---

aws-sso-cli
<pre>testing.tRunner.func1.2({0x102a2a460, 0xd3d53000040})
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/testing/testing.go:1974 +0x232
testing.tRunner.func1()
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/testing/testing.go:1977 +0x349
panic({0x102a2a460?, 0xd3d53000040?})
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/runtime/panic.go:860 +0x13a
net/http/httptest.newLocalListener()
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/net/http/httptest/server.go:72 +0xda
net/http/httptest.NewUnstartedServer(...)
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x102ac2880, 0x102abe538})
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/net/http/httptest/server.go:107 +0x25
github.com/synfinatic/aws-sso-cli/internal/ecs/client.TestECSClientSubmitCredsPass(0xd3d52f19b08)
	/nix/build/nix-41314-2524298387/source/internal/ecs/client/client_test.go:138 +0x3e
testing.tRunner(0xd3d52f19b08, 0x102abe470)
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/testing/testing.go:2036 +0xea
created by testing.(*T).Run in goroutine 1
	/nix/store/3f2jzvxmhhlarjqxy1p7i9r5l34siz29-go-1.26.3/share/go/src/testing/testing.go:2101 +0x4c5
FAIL	github.com/synfinatic/aws-sso-cli/internal/ecs/client	0.733s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- aws-sso-cli

---

aws-sso-cli
<pre>testing.tRunner.func1.2({0x104899300, 0x3fa814692030})
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:1974 +0x1a0
testing.tRunner.func1()
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:1977 +0x318
panic({0x104899300?, 0x3fa814692030?})
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/runtime/panic.go:860 +0x12c
net/http/httptest.newLocalListener()
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/net/http/httptest/server.go:72 +0xd4
net/http/httptest.NewUnstartedServer(...)
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/net/http/httptest/server.go:120
net/http/httptest.NewServer({0x104931400, 0x10492d0a8})
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/net/http/httptest/server.go:107 +0x28
github.com/synfinatic/aws-sso-cli/internal/ecs/client.TestECSAuthFailures(0x3fa81476b688)
	/nix/build/nix-7886-2915189577/source/internal/ecs/client/client_test.go:261 +0x3c
testing.tRunner(0x3fa81476b688, 0x10492cfc0)
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:2036 +0xc4
created by testing.(*T).Run in goroutine 1
	/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3/share/go/src/testing/testing.go:2101 +0x3a8
FAIL	github.com/synfinatic/aws-sso-cli/internal/ecs/client	0.028s
FAIL</pre>
