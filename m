From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ory-hydra: run upstream test suite
Date: Tue, 07 Apr 2026 04:34:36 +0000
Message-ID: <502029.c4196475685@nixpkgs.nixlore.dev>
In-Reply-To: <502029@nixpkgs.nixlore.dev>
References: <502029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502029#issuecomment-4196475685
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502029`
Commit: [`44106899aee77c4d514c1733029f8617cb622d2b`](https://github.com/NixOS/nixpkgs/commit/44106899aee77c4d514c1733029f8617cb622d2b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/44106899aee77c4d514c1733029f8617cb622d2b..pull/502029/head))
Merge: [`22ed4bed99ab942f0d5ffb69f5acddf89d5fc8bb`](https://github.com/NixOS/nixpkgs/commit/22ed4bed99ab942f0d5ffb69f5acddf89d5fc8bb)

Logs: https://github.com/debtquity/nixpkgs-review-gha/actions/runs/24064137085

---
### `x86_64-linux`

  :x: 1 package failed to build:

- ory-hydra

---

Error logs: `x86_64-linux`

ory-hydra
<pre>ok  	github.com/ory/hydra/v2/spec	0.040s
?   	github.com/ory/hydra/v2/test	[no test files]
?   	github.com/ory/hydra/v2/test/mock-cb	[no test files]
?   	github.com/ory/hydra/v2/test/mock-client	[no test files]
?   	github.com/ory/hydra/v2/test/mock-lcp	[no test files]
ok  	github.com/ory/hydra/v2/x	0.205s
?   	github.com/ory/hydra/v2/x/events	[no test files]
time=2026-04-07T04:29:47Z level=info msg=No tracer configured - skipping tracing setup audience=application service_name=Ory Hydra service_version=master
--- FAIL: TestOAuth2AwareCORSMiddleware (0.03s)
    helpers.go:25:
        	Error Trace:	github.com/ory/x@v0.0.724/testingx/helpers.go:25
        	            				github.com/ory/hydra/v2/internal/testhelpers/driver.go:72
        	            				github.com/ory/hydra/v2/x/oauth2cors/cors_test.go:34
        	Error:      	Should NOT be empty, but was
        	Test:       	TestOAuth2AwareCORSMiddleware
        	Messages:   	could not determine repo root using path: &quot;github.com/ory/hydra/v2/internal/testhelpers/driver.go&quot;
FAIL
FAIL	github.com/ory/hydra/v2/x/oauth2cors	0.075s
?   	github.com/ory/hydra/v2/x/swagger	[no test files]
FAIL</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- ory-hydra

---

Error logs: `aarch64-linux`

ory-hydra
<pre>ok  	github.com/ory/hydra/v2/spec	0.017s
?   	github.com/ory/hydra/v2/test	[no test files]
?   	github.com/ory/hydra/v2/test/mock-cb	[no test files]
?   	github.com/ory/hydra/v2/test/mock-client	[no test files]
?   	github.com/ory/hydra/v2/test/mock-lcp	[no test files]
ok  	github.com/ory/hydra/v2/x	0.182s
?   	github.com/ory/hydra/v2/x/events	[no test files]
time=2026-04-07T04:29:20Z level=info msg=No tracer configured - skipping tracing setup audience=application service_name=Ory Hydra service_version=master
--- FAIL: TestOAuth2AwareCORSMiddleware (0.01s)
    helpers.go:25:
        	Error Trace:	github.com/ory/x@v0.0.724/testingx/helpers.go:25
        	            				github.com/ory/hydra/v2/internal/testhelpers/driver.go:72
        	            				github.com/ory/hydra/v2/x/oauth2cors/cors_test.go:34
        	Error:      	Should NOT be empty, but was
        	Test:       	TestOAuth2AwareCORSMiddleware
        	Messages:   	could not determine repo root using path: &quot;github.com/ory/hydra/v2/internal/testhelpers/driver.go&quot;
FAIL
FAIL	github.com/ory/hydra/v2/x/oauth2cors	0.036s
?   	github.com/ory/hydra/v2/x/swagger	[no test files]
FAIL</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- ory-hydra

---

Error logs: `x86_64-darwin`

ory-hydra
<pre>ok  	github.com/ory/hydra/v2/spec	1.916s
?   	github.com/ory/hydra/v2/test	[no test files]
?   	github.com/ory/hydra/v2/test/mock-cb	[no test files]
?   	github.com/ory/hydra/v2/test/mock-client	[no test files]
?   	github.com/ory/hydra/v2/test/mock-lcp	[no test files]
ok  	github.com/ory/hydra/v2/x	2.170s
?   	github.com/ory/hydra/v2/x/events	[no test files]
time=2026-04-07T04:34:03Z level=info msg=No tracer configured - skipping tracing setup audience=application service_name=Ory Hydra service_version=master
--- FAIL: TestOAuth2AwareCORSMiddleware (0.04s)
    helpers.go:25:
        	Error Trace:	github.com/ory/x@v0.0.724/testingx/helpers.go:25
        	            				github.com/ory/hydra/v2/internal/testhelpers/driver.go:72
        	            				github.com/ory/hydra/v2/x/oauth2cors/cors_test.go:34
        	Error:      	Should NOT be empty, but was
        	Test:       	TestOAuth2AwareCORSMiddleware
        	Messages:   	could not determine repo root using path: &quot;github.com/ory/hydra/v2/internal/testhelpers/driver.go&quot;
FAIL
FAIL	github.com/ory/hydra/v2/x/oauth2cors	2.338s
?   	github.com/ory/hydra/v2/x/swagger	[no test files]
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- ory-hydra

---

Error logs: `aarch64-darwin`

ory-hydra
<pre>ok  	github.com/ory/hydra/v2/spec	0.026s
?   	github.com/ory/hydra/v2/test	[no test files]
?   	github.com/ory/hydra/v2/test/mock-cb	[no test files]
?   	github.com/ory/hydra/v2/test/mock-client	[no test files]
?   	github.com/ory/hydra/v2/test/mock-lcp	[no test files]
ok  	github.com/ory/hydra/v2/x	0.234s
?   	github.com/ory/hydra/v2/x/events	[no test files]
time=2026-04-07T04:30:04Z level=info msg=No tracer configured - skipping tracing setup audience=application service_name=Ory Hydra service_version=master
--- FAIL: TestOAuth2AwareCORSMiddleware (0.02s)
    helpers.go:25:
        	Error Trace:	github.com/ory/x@v0.0.724/testingx/helpers.go:25
        	            				github.com/ory/hydra/v2/internal/testhelpers/driver.go:72
        	            				github.com/ory/hydra/v2/x/oauth2cors/cors_test.go:34
        	Error:      	Should NOT be empty, but was
        	Test:       	TestOAuth2AwareCORSMiddleware
        	Messages:   	could not determine repo root using path: &quot;github.com/ory/hydra/v2/internal/testhelpers/driver.go&quot;
FAIL
FAIL	github.com/ory/hydra/v2/x/oauth2cors	0.060s
?   	github.com/ory/hydra/v2/x/swagger	[no test files]
FAIL</pre>
