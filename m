From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ory-hydra: run upstream test suite
Date: Sat, 21 Mar 2026 21:04:48 +0000
Message-ID: <502029.c4104404447@nixpkgs.nixlore.dev>
In-Reply-To: <502029@nixpkgs.nixlore.dev>
References: <502029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502029#issuecomment-4104404447
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502029`
Commit: [`34d4d379c90295a98e75c09e5d9444264ba9ef32`](https://github.com/NixOS/nixpkgs/commit/34d4d379c90295a98e75c09e5d9444264ba9ef32) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/34d4d379c90295a98e75c09e5d9444264ba9ef32..pull/502029/head))
Merge: [`8820903baa634ef492ae8bbd9a40ad1cb1bf9610`](https://github.com/NixOS/nixpkgs/commit/8820903baa634ef492ae8bbd9a40ad1cb1bf9610)

Logs: https://github.com/debtquity/nixpkgs-review-gha/actions/runs/23388596310

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ory-hydra

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ory-hydra

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- ory-hydra

---

Error logs: `x86_64-darwin`

ory-hydra
<pre>net/http/httptest.NewUnstartedServer(...)
	net/http/httptest/server.go:120
net/http/httptest.NewServer({0x102a38c20, 0x322f895879b0})
	net/http/httptest/server.go:107 +0x25
github.com/ory/hydra/v2/internal/testhelpers.NewConfigurableOAuth2Server({0x102a4c678, 0x322f88f03040}, {0x102a63df8, 0x322f886e06c8}, 0x322f887de700)
	github.com/ory/hydra/v2/internal/testhelpers/oauth2.go:85 +0x36f
github.com/ory/hydra/v2/internal/testhelpers.NewOAuth2Server({0x102a4c678, 0x322f88f03040}, {0x102a63df8, 0x322f886e06c8}, 0x322f887de700)
	github.com/ory/hydra/v2/internal/testhelpers/oauth2.go:66 +0x10b
github.com/ory/hydra/v2/cmd_test.setupRoutes(0x322f886e06c8, 0x322f886c6608)
	github.com/ory/hydra/v2/cmd/cmd_helper_test.go:40 +0x88
github.com/ory/hydra/v2/cmd_test.setup(0x322f886e06c8, 0x322f886c6608)
	github.com/ory/hydra/v2/cmd/cmd_helper_test.go:49 +0x25
github.com/ory/hydra/v2/cmd_test.TestCreateClient(0x322f886e06c8)
	github.com/ory/hydra/v2/cmd/cmd_create_client_test.go:23 +0x2e
testing.tRunner(0x322f886e06c8, 0x102a2a020)
	testing/testing.go:2036 +0xea
created by testing.(*T).Run in goroutine 1
	testing/testing.go:2101 +0x4c5
FAIL	github.com/ory/hydra/v2/cmd	2.611s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- ory-hydra

---

Error logs: `aarch64-darwin`

ory-hydra
<pre>net/http/httptest.NewUnstartedServer(...)
	net/http/httptest/server.go:120
net/http/httptest.NewServer({0x107448f00, 0x4604d0fafad0})
	net/http/httptest/server.go:107 +0x28
github.com/ory/hydra/v2/internal/testhelpers.NewConfigurableOAuth2Server({0x10745c958, 0x4604d0fcd2c0}, {0x1074740d8, 0x4604d0e1b688}, 0x4604d06ee1c0)
	github.com/ory/hydra/v2/internal/testhelpers/oauth2.go:85 +0x2ec
github.com/ory/hydra/v2/internal/testhelpers.NewOAuth2Server({0x10745c958, 0x4604d0fcd2c0}, {0x1074740d8, 0x4604d0e1b688}, 0x4604d06ee1c0)
	github.com/ory/hydra/v2/internal/testhelpers/oauth2.go:66 +0x104
github.com/ory/hydra/v2/cmd_test.setupRoutes(0x4604d0e1b688, 0x4604d04dc908)
	github.com/ory/hydra/v2/cmd/cmd_helper_test.go:40 +0x88
github.com/ory/hydra/v2/cmd_test.setup(0x4604d0e1b688, 0x4604d04dc908)
	github.com/ory/hydra/v2/cmd/cmd_helper_test.go:49 +0x24
github.com/ory/hydra/v2/cmd_test.TestCreateClient(0x4604d0e1b688)
	github.com/ory/hydra/v2/cmd/cmd_create_client_test.go:23 +0x30
testing.tRunner(0x4604d0e1b688, 0x10743a320)
	testing/testing.go:2036 +0xc4
created by testing.(*T).Run in goroutine 1
	testing/testing.go:2101 +0x3a8
FAIL	github.com/ory/hydra/v2/cmd	0.235s
FAIL</pre>
