From: "Knuspii" <Knuspii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] okteto: 3.16.0 -> 3.17.1
Date: Mon, 23 Mar 2026 20:37:50 +0000
Message-ID: <500907.c4113559669@nixpkgs.nixlore.dev>
In-Reply-To: <500907@nixpkgs.nixlore.dev>
References: <500907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500907#issuecomment-4113559669
X-GitHub-Login: Knuspii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 500907`
Commit: [`499c650ed4e80ca6a342a5dfba0fb67160e8dc74`](https://github.com/NixOS/nixpkgs/commit/499c650ed4e80ca6a342a5dfba0fb67160e8dc74) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/499c650ed4e80ca6a342a5dfba0fb67160e8dc74..pull/500907/head))
Merge: [`90d7531f056a4ab1ccba10da31a3ae3c9c6faa55`](https://github.com/NixOS/nixpkgs/commit/90d7531f056a4ab1ccba10da31a3ae3c9c6faa55)

Logs: https://github.com/Knuspii/nixpkgs-review-gha/actions/runs/23457764054

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- okteto

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- okteto

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build: **Looks like the test assumes port 10100 is free, which isn't guaranteed in a sandboxed environment.**

- okteto

---

Error logs: `x86_64-darwin`

okteto
<pre>ok  	github.com/okteto/okteto/pkg/divert	1.799s
ok  	github.com/okteto/okteto/pkg/divert/istio	1.755s
ok  	github.com/okteto/okteto/pkg/divert/nginx	2.232s
ok  	github.com/okteto/okteto/pkg/env	0.524s
ok  	github.com/okteto/okteto/pkg/errors	0.542s
ok  	github.com/okteto/okteto/pkg/externalresource	1.500s
ok  	github.com/okteto/okteto/pkg/filesystem	0.561s
ok  	github.com/okteto/okteto/pkg/filesystem/fake	0.451s
ok  	github.com/okteto/okteto/pkg/format	0.366s
ok  	github.com/okteto/okteto/pkg/http	0.459s
ok  	github.com/okteto/okteto/pkg/ignore	0.462s
ok  	github.com/okteto/okteto/pkg/insights	1.959s
ok  	github.com/okteto/okteto/pkg/k8s/apps	2.174s
ok  	github.com/okteto/okteto/pkg/k8s/configmaps	1.941s
ok  	github.com/okteto/okteto/pkg/k8s/deployments	1.911s
--- FAIL: TestAdd (0.03s)
    manager_test.go:30: local port 10100 is already in-use in your local machine
FAIL
FAIL	github.com/okteto/okteto/pkg/k8s/forward	1.671s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build: **Looks like the test assumes port 10100 is free, which isn't guaranteed in a sandboxed environment.**

- okteto

---

Error logs: `aarch64-darwin`

okteto
<pre>ok  	github.com/okteto/okteto/pkg/divert	0.024s
ok  	github.com/okteto/okteto/pkg/divert/istio	0.026s
ok  	github.com/okteto/okteto/pkg/divert/nginx	0.066s
ok  	github.com/okteto/okteto/pkg/env	0.011s
ok  	github.com/okteto/okteto/pkg/errors	0.009s
ok  	github.com/okteto/okteto/pkg/externalresource	0.022s
ok  	github.com/okteto/okteto/pkg/filesystem	0.012s
ok  	github.com/okteto/okteto/pkg/filesystem/fake	0.008s
ok  	github.com/okteto/okteto/pkg/format	0.006s
ok  	github.com/okteto/okteto/pkg/http	0.009s
ok  	github.com/okteto/okteto/pkg/ignore	0.008s
ok  	github.com/okteto/okteto/pkg/insights	0.028s
ok  	github.com/okteto/okteto/pkg/k8s/apps	0.040s
ok  	github.com/okteto/okteto/pkg/k8s/configmaps	0.030s
ok  	github.com/okteto/okteto/pkg/k8s/deployments	0.028s
--- FAIL: TestAdd (0.00s)
    manager_test.go:30: local port 10100 is already in-use in your local machine
FAIL
FAIL	github.com/okteto/okteto/pkg/k8s/forward	0.024s
FAIL</pre>
