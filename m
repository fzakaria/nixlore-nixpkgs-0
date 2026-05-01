From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-policy-agent: 1.15.2 -> 1.16.0
Date: Fri, 01 May 2026 08:49:51 +0000
Message-ID: <515161.c4358571649@nixpkgs.nixlore.dev>
In-Reply-To: <515161@nixpkgs.nixlore.dev>
References: <515161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515161#issuecomment-4358571649
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 515161`
Commit: [`3cb4ef687d9291449c984d45591b662ee4e1151e`](https://github.com/NixOS/nixpkgs/commit/3cb4ef687d9291449c984d45591b662ee4e1151e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3cb4ef687d9291449c984d45591b662ee4e1151e..pull/515161/head))
Merge: [`16548fee0f574f96af63c798ce15999af4a41b70`](https://github.com/NixOS/nixpkgs/commit/16548fee0f574f96af63c798ce15999af4a41b70)

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/25207651116

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- matrix-authentication-service
- open-policy-agent

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- matrix-authentication-service
- open-policy-agent

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- matrix-authentication-service
- open-policy-agent

---

Error logs: `x86_64-darwin`

open-policy-agent
<pre>ok  	github.com/open-policy-agent/opa/v1/plugins/server/decoding	0.560s
ok  	github.com/open-policy-agent/opa/v1/plugins/server/encoding	0.602s
ok  	github.com/open-policy-agent/opa/v1/plugins/server/metrics	0.562s
ok  	github.com/open-policy-agent/opa/v1/plugins/status	2.453s
ok  	github.com/open-policy-agent/opa/v1/profiler	1.238s
ok  	github.com/open-policy-agent/opa/v1/refactor	0.891s
ok  	github.com/open-policy-agent/opa/v1/rego	3.144s
ok  	github.com/open-policy-agent/opa/v1/rego/compile	1.184s
ok  	github.com/open-policy-agent/opa/v1/repl	1.421s
?   	github.com/open-policy-agent/opa/v1/resolver	[no test files]
ok  	github.com/open-policy-agent/opa/v1/runtime	5.440s
?   	github.com/open-policy-agent/opa/v1/runtime/info	[no test files]
ok  	github.com/open-policy-agent/opa/v1/schemas	0.445s
ok  	github.com/open-policy-agent/opa/v1/sdk	2.074s
?   	github.com/open-policy-agent/opa/v1/sdk/test	[no test files]
# github.com/open-policy-agent/opa/v1/server [github.com/open-policy-agent/opa/v1/server.test]
v1/server/compile_handler_test.go:43:50: undefined: fixture
v1/server/compile_handler_test.go:58:9: undefined: newFixtureWithStore
FAIL	github.com/open-policy-agent/opa/v1/server [build failed]
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- matrix-authentication-service
- open-policy-agent

---

Error logs: `aarch64-darwin`

open-policy-agent
<pre>ok  	github.com/open-policy-agent/opa/v1/plugins/server/decoding	0.025s
ok  	github.com/open-policy-agent/opa/v1/plugins/server/encoding	0.024s
ok  	github.com/open-policy-agent/opa/v1/plugins/server/metrics	0.025s
ok  	github.com/open-policy-agent/opa/v1/plugins/status	1.072s
ok  	github.com/open-policy-agent/opa/v1/profiler	0.192s
ok  	github.com/open-policy-agent/opa/v1/refactor	0.040s
ok  	github.com/open-policy-agent/opa/v1/rego	1.378s
ok  	github.com/open-policy-agent/opa/v1/rego/compile	0.038s
ok  	github.com/open-policy-agent/opa/v1/repl	0.182s
?   	github.com/open-policy-agent/opa/v1/resolver	[no test files]
ok  	github.com/open-policy-agent/opa/v1/runtime	3.150s
?   	github.com/open-policy-agent/opa/v1/runtime/info	[no test files]
ok  	github.com/open-policy-agent/opa/v1/schemas	0.015s
ok  	github.com/open-policy-agent/opa/v1/sdk	0.445s
?   	github.com/open-policy-agent/opa/v1/sdk/test	[no test files]
# github.com/open-policy-agent/opa/v1/server [github.com/open-policy-agent/opa/v1/server.test]
v1/server/compile_handler_test.go:43:50: undefined: fixture
v1/server/compile_handler_test.go:58:9: undefined: newFixtureWithStore
FAIL	github.com/open-policy-agent/opa/v1/server [build failed]
FAIL</pre>
