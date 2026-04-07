From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.11] nhost-cli: 1.31.3 -> 1.42.1
Date: Tue, 07 Apr 2026 04:27:04 +0000
Message-ID: <506545.c4196450064@nixpkgs.nixlore.dev>
In-Reply-To: <506545@nixpkgs.nixlore.dev>
References: <506545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506545#issuecomment-4196450064
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 506545`
Commit: [`48b62dcc9918de14e89400e266658c903eae8e05`](https://github.com/NixOS/nixpkgs/commit/48b62dcc9918de14e89400e266658c903eae8e05) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/48b62dcc9918de14e89400e266658c903eae8e05..pull/506545/head))
Merge: [`a0d5c697d92b0e23c1f4823eb95628024262b41c`](https://github.com/NixOS/nixpkgs/commit/a0d5c697d92b0e23c1f4823eb95628024262b41c)

Logs: https://github.com/Eveeifyeve/nixpkgs-review-gha/actions/runs/24064033902

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nhost-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nhost-cli

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- nhost-cli

---

Error logs: `x86_64-darwin`

nhost-cli
<pre>Building subPackage ./mcp/tools/cloud
Building subPackage ./mcp/tools/docs
Building subPackage ./mcp/tools/project
Building subPackage ./mcp/tools/schemas
Building subPackage ./nhostclient/graphql
Building subPackage ./pkg/docssearch
Building subPackage ./pkg/frontmatter
Building subPackage ./project
Building subPackage ./project/env
Building subPackage ./software
Building subPackage ./ssl
Building subPackage ./system
buildPhase completed in 2 minutes 35 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
--- FAIL: TestStartCallbackServer (0.01s)
    wf_login_test.go:179: failed to start callback server: failed to start callback server: listen tcp 127.0.0.1:0: bind: operation not permitted
FAIL
FAIL	github.com/nhost/nhost/cli/clienv	0.803s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- nhost-cli

---

Error logs: `aarch64-darwin`

nhost-cli
<pre>Building subPackage ./mcp/tools/cloud
Building subPackage ./mcp/tools/docs
Building subPackage ./mcp/tools/project
Building subPackage ./mcp/tools/schemas
Building subPackage ./nhostclient/graphql
Building subPackage ./pkg/docssearch
Building subPackage ./pkg/frontmatter
Building subPackage ./project
Building subPackage ./project/env
Building subPackage ./software
Building subPackage ./ssl
Building subPackage ./system
buildPhase completed in 2 minutes 17 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
--- FAIL: TestStartCallbackServer (0.00s)
    wf_login_test.go:179: failed to start callback server: failed to start callback server: listen tcp 127.0.0.1:0: bind: operation not permitted
FAIL
FAIL	github.com/nhost/nhost/cli/clienv	0.032s
FAIL</pre>
