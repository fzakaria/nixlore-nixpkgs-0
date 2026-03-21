From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oathkeeper: run upstream test suite
Date: Sat, 21 Mar 2026 21:15:41 +0000
Message-ID: <502030.c4104429376@nixpkgs.nixlore.dev>
In-Reply-To: <502030@nixpkgs.nixlore.dev>
References: <502030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502030#issuecomment-4104429376
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502030`
Commit: [`0c388dc603333fbeddde8232bba5f51f0d560bc0`](https://github.com/NixOS/nixpkgs/commit/0c388dc603333fbeddde8232bba5f51f0d560bc0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0c388dc603333fbeddde8232bba5f51f0d560bc0..pull/502030/head))
Merge: [`277a4d89b6627f859c795f0675bf68079f26cb66`](https://github.com/NixOS/nixpkgs/commit/277a4d89b6627f859c795f0675bf68079f26cb66)

Logs: https://github.com/debtquity/nixpkgs-review-gha/actions/runs/23388601016

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- oathkeeper

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- oathkeeper

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- oathkeeper

---

Error logs: `x86_64-darwin`

oathkeeper
<pre>net/http/httptest.newLocalListener()
	net/http/httptest/server.go:72 +0xda
net/http/httptest.NewUnstartedServer(...)
	net/http/httptest/server.go:120
net/http/httptest.NewServer({0x1081e1860, 0x1081d3b08})
	net/http/httptest/server.go:107 +0x25
github.com/ory/oathkeeper/rule_test.TestFetcherReload(0x3bb11cca488)
	github.com/ory/oathkeeper/rule/fetcher_default_test.go:97 +0x454
testing.tRunner(0x3bb11cca488, 0x1081d3980)
	testing/testing.go:2036 +0xea
created by testing.(*T).Run in goroutine 1
	testing/testing.go:2101 +0x4c5
FAIL	github.com/ory/oathkeeper/rule	2.981s
?   	github.com/ory/oathkeeper/spec	[no test files]
?   	github.com/ory/oathkeeper/test/bearer-token/okapi	[no test files]
?   	github.com/ory/oathkeeper/test/e2e/okapi	[no test files]
?   	github.com/ory/oathkeeper/test/e2e/okclient	[no test files]
?   	github.com/ory/oathkeeper/x	[no test files]
?   	github.com/ory/oathkeeper/x/header	[no test files]
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- oathkeeper

---

Error logs: `aarch64-darwin`

oathkeeper
<pre>net/http/httptest.newLocalListener()
	net/http/httptest/server.go:72 +0xd4
net/http/httptest.NewUnstartedServer(...)
	net/http/httptest/server.go:120
net/http/httptest.NewServer({0x1059d3220, 0x1059c5508})
	net/http/httptest/server.go:107 +0x28
github.com/ory/oathkeeper/rule_test.TestFetcherReload(0x3be6bfce6488)
	github.com/ory/oathkeeper/rule/fetcher_default_test.go:97 +0x3c8
testing.tRunner(0x3be6bfce6488, 0x1059c5380)
	testing/testing.go:2036 +0xc4
created by testing.(*T).Run in goroutine 1
	testing/testing.go:2101 +0x3a8
FAIL	github.com/ory/oathkeeper/rule	0.084s
?   	github.com/ory/oathkeeper/spec	[no test files]
?   	github.com/ory/oathkeeper/test/bearer-token/okapi	[no test files]
?   	github.com/ory/oathkeeper/test/e2e/okapi	[no test files]
?   	github.com/ory/oathkeeper/test/e2e/okclient	[no test files]
?   	github.com/ory/oathkeeper/x	[no test files]
?   	github.com/ory/oathkeeper/x/header	[no test files]
FAIL</pre>
