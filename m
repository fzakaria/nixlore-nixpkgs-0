From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-policy-agent: 1.6.0 -> 1.7.0
Date: Thu, 07 Aug 2025 09:37:17 +0000
Message-ID: <429944.c3163320624@nixpkgs.nixlore.dev>
In-Reply-To: <429944@nixpkgs.nixlore.dev>
References: <429944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429944#issuecomment-3163320624
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 429944`

Logs: https://github.com/katexochen/nixpkgs-review-gha/actions/runs/16799970793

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
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- matrix-authentication-service
- open-policy-agent

---

Error logs: `x86_64-darwin`

open-policy-agent
<pre>ok  	github.com/open-policy-agent/opa/internal/jwx/jws/sign	0.347s
ok  	github.com/open-policy-agent/opa/internal/jwx/jws/verify	0.353s
ok  	github.com/open-policy-agent/opa/internal/lcss	0.311s
ok  	github.com/open-policy-agent/opa/internal/leb128	0.300s
ok  	github.com/open-policy-agent/opa/internal/logging	0.354s
ok  	github.com/open-policy-agent/opa/internal/merge	0.357s
ok  	github.com/open-policy-agent/opa/internal/pathwatcher	0.463s
ok  	github.com/open-policy-agent/opa/internal/planner	0.536s
ok  	github.com/open-policy-agent/opa/internal/presentation	1.029s
ok  	github.com/open-policy-agent/opa/internal/prometheus	0.558s [no tests to run]
time="2025-08-07T09:13:38Z" level=debug msg="Received response from kms sign digest service." headers="map[Content-Length:[13] Content-Type:[text/plain; charset=utf-8] Date:[Thu, 07 Aug 2025 09:13:38 GMT]]" status="500 Internal Server Error" url="http://127.0.0.1:49311"
time="2025-08-07T09:13:38Z" level=debug msg="Error response with response body: Backend error"
time="2025-08-07T09:13:38Z" level=debug msg="Received response from kms sign digest service." headers="map[Content-Length:[38] Content-Type:[text/plain; charset=utf-8] Date:[Thu, 07 Aug 2025 09:13:38 GMT]]" status="400 Bad Request" url="http://127.0.0.1:49313"
time="2025-08-07T09:13:38Z" level=debug msg="Error response with response body: { \"__type\" :\"SerializationException\" }"
--- FAIL: TestKMS_SignDigest (0.05s)
    --- FAIL: TestKMS_SignDigest/valid_response (0.02s)
        kms_test.go:49: expected no error, got: kms sign digest HTTP request failed: Post "http://127.0.0.1:49310": dial tcp 127.0.0.1:49310: connect: operation not permitted
FAIL
FAIL	github.com/open-policy-agent/opa/internal/providers/aws	0.645s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- matrix-authentication-service
- open-policy-agent
