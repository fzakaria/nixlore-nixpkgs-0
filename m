From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goconvey: fix go 1.25 build error by explicitly using buildGo124Module
Date: Wed, 14 Jan 2026 00:34:10 +0000
Message-ID: <475675.c3747151600@nixpkgs.nixlore.dev>
In-Reply-To: <475675@nixpkgs.nixlore.dev>
References: <475675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475675#issuecomment-3747151600
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 475675`
Commit: [`944e3306dff2641f631049a4ab1a0bfe1faeda06`](https://github.com/NixOS/nixpkgs/commit/944e3306dff2641f631049a4ab1a0bfe1faeda06) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/944e3306dff2641f631049a4ab1a0bfe1faeda06..pull/475675/head))
Merge: [`c147ef94c902808dc043914897087862a199f486`](https://github.com/NixOS/nixpkgs/commit/c147ef94c902808dc043914897087862a199f486)

Logs: https://github.com/magnetophon/nixpkgs-review-gha/actions/runs/20977576907

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- goconvey

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- goconvey

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- goconvey

---

Error logs: `x86_64-darwin`

goconvey
<pre>Building subPackage ./convey
Building subPackage ./convey/gotest
Building subPackage ./convey/reporting
Building subPackage ./web/server/api
Building subPackage ./web/server/contract
Building subPackage ./web/server/executor
Building subPackage ./web/server/messaging
Building subPackage ./web/server/parser
Building subPackage ./web/server/system
Building subPackage ./web/server/watch
buildPhase completed in 47 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
--- FAIL: TestEmbeddedAssertionReported (0.01s)
    reporting_hooks_test.go:254: Expected &#x27;Begin|A|Error|Exit|End&#x27; to be &#x27;Begin|A|Success|Exit|End&#x27; but it wasn&#x27;t. See &#x27;reporting_hooks_test.go&#x27; at line 229.
--- FAIL: TestEmbeddedContextHelperReported (0.01s)
    reporting_hooks_test.go:254: Expected &#x27;Begin|A|Error|Exit|End&#x27; to be &#x27;Begin|A|Embedded|Success|Exit|Exit|End&#x27; but it wasn&#x27;t. See &#x27;reporting_hooks_test.go&#x27; at line 248.
FAIL
FAIL	github.com/smartystreets/goconvey/convey	0.676s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- goconvey

---

Error logs: `aarch64-darwin`

goconvey
<pre>Building subPackage .
Building subPackage ./convey
Building subPackage ./convey/gotest
Building subPackage ./convey/reporting
Building subPackage ./web/server/api
Building subPackage ./web/server/contract
Building subPackage ./web/server/executor
Building subPackage ./web/server/messaging
Building subPackage ./web/server/parser
Building subPackage ./web/server/system
Building subPackage ./web/server/watch
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
--- FAIL: TestEmbeddedAssertionReported (0.00s)
    reporting_hooks_test.go:254: Expected &#x27;Begin|A|Error|Exit|End&#x27; to be &#x27;Begin|A|Success|Exit|End&#x27; but it wasn&#x27;t. See &#x27;reporting_hooks_test.go&#x27; at line 229.
--- FAIL: TestEmbeddedContextHelperReported (0.00s)
    reporting_hooks_test.go:254: Expected &#x27;Begin|A|Error|Exit|End&#x27; to be &#x27;Begin|A|Embedded|Success|Exit|Exit|End&#x27; but it wasn&#x27;t. See &#x27;reporting_hooks_test.go&#x27; at line 248.
FAIL
FAIL	github.com/smartystreets/goconvey/convey	0.041s
FAIL</pre>
