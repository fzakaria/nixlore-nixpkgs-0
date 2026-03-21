From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keto: run upstream test suite
Date: Sat, 21 Mar 2026 21:04:04 +0000
Message-ID: <502025.c4104402833@nixpkgs.nixlore.dev>
In-Reply-To: <502025@nixpkgs.nixlore.dev>
References: <502025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502025#issuecomment-4104402833
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502025`
Commit: [`952671d6a1b22a8c3bf0f905f6b458b6d660ff3e`](https://github.com/NixOS/nixpkgs/commit/952671d6a1b22a8c3bf0f905f6b458b6d660ff3e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/952671d6a1b22a8c3bf0f905f6b458b6d660ff3e..pull/502025/head))
Merge: [`bb78b847e4c4071d83556a2b9f7c3c2c8d8cd494`](https://github.com/NixOS/nixpkgs/commit/bb78b847e4c4071d83556a2b9f7c3c2c8d8cd494)

Logs: https://github.com/debtquity/nixpkgs-review-gha/actions/runs/23388580844

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- keto

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- keto

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- keto

---

Error logs: `x86_64-darwin`

keto
<pre>	net/http/httptest/server.go:120
net/http/httptest.NewServer({0x106ae9380, 0x3349015042e0})
	net/http/httptest/server.go:107 +0x25
github.com/ory/keto/internal/schema_test.TestNewHandler(0x334901577688)
	github.com/ory/keto/internal/schema/handler_test.go:36 +0x13a
testing.tRunner(0x334901577688, 0x106addc50)
	testing/testing.go:2036 +0xea
created by testing.(*T).Run in goroutine 1
	testing/testing.go:2101 +0x4c5
FAIL	github.com/ory/keto/internal/schema	2.853s
?   	github.com/ory/keto/internal/x	[no test files]
ok  	github.com/ory/keto/internal/x/dbx	2.039s
ok  	github.com/ory/keto/internal/x/graph	2.026s
ok  	github.com/ory/keto/internal/x/validate	0.837s
ok  	github.com/ory/keto/ketoapi	0.885s
ok  	github.com/ory/keto/ketoctx	1.776s
?   	github.com/ory/keto/ketodriver	[no test files]
?   	github.com/ory/keto/spec	[no test files]
?   	github.com/ory/keto/x/events	[no test files]
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- keto

---

Error logs: `aarch64-darwin`

keto
<pre>	net/http/httptest/server.go:120
net/http/httptest.NewServer({0x104e8c640, 0x3b667682530})
	net/http/httptest/server.go:107 +0x28
github.com/ory/keto/internal/schema_test.TestNewHandler(0x3b667c76d88)
	github.com/ory/keto/internal/schema/handler_test.go:36 +0x154
testing.tRunner(0x3b667c76d88, 0x104e80f30)
	testing/testing.go:2036 +0xc4
created by testing.(*T).Run in goroutine 1
	testing/testing.go:2101 +0x3a8
FAIL	github.com/ory/keto/internal/schema	0.072s
?   	github.com/ory/keto/internal/x	[no test files]
ok  	github.com/ory/keto/internal/x/dbx	0.021s
ok  	github.com/ory/keto/internal/x/graph	0.040s
ok  	github.com/ory/keto/internal/x/validate	0.012s
ok  	github.com/ory/keto/ketoapi	0.012s
ok  	github.com/ory/keto/ketoctx	0.024s
?   	github.com/ory/keto/ketodriver	[no test files]
?   	github.com/ory/keto/spec	[no test files]
?   	github.com/ory/keto/x/events	[no test files]
FAIL</pre>
