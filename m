From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubeshark: 52.10.3 -> 53.2.3
Date: Wed, 22 Apr 2026 08:47:05 +0000
Message-ID: <512296.c4294814774@nixpkgs.nixlore.dev>
In-Reply-To: <512296@nixpkgs.nixlore.dev>
References: <512296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512296#issuecomment-4294814774
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512296`
Commit: [`dde0e19dfffbc01d8a2f50ca3d64dad2114a3a43`](https://github.com/NixOS/nixpkgs/commit/dde0e19dfffbc01d8a2f50ca3d64dad2114a3a43) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dde0e19dfffbc01d8a2f50ca3d64dad2114a3a43..pull/512296/head))
Merge: [`260fed0f0bb7e131794d5161f5f673a9a2461cad`](https://github.com/NixOS/nixpkgs/commit/260fed0f0bb7e131794d5161f5f673a9a2461cad)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/24768541417

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kubeshark

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kubeshark

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- kubeshark

---

Error logs: `x86_64-darwin`

kubeshark
<pre>github.com/kubeshark/kubeshark/cmd.TestMCP_ToolsList_WithHubBackend(0x2129f847cd88)
	github.com/kubeshark/kubeshark/cmd/mcp_test.go:165 +0x45
testing.tRunner(0x2129f847cd88, 0x104b250c8)
	testing/testing.go:2036 +0xea
created by testing.(*T).Run in goroutine 1
	testing/testing.go:2101 +0x4c5
FAIL	github.com/kubeshark/kubeshark/cmd	4.502s
ok  	github.com/kubeshark/kubeshark/config	0.920s
?   	github.com/kubeshark/kubeshark/config/configStructs	[no test files]
?   	github.com/kubeshark/kubeshark/debounce	[no test files]
?   	github.com/kubeshark/kubeshark/errormessage	[no test files]
?   	github.com/kubeshark/kubeshark/internal/connect	[no test files]
?   	github.com/kubeshark/kubeshark/kubernetes	[no test files]
?   	github.com/kubeshark/kubeshark/kubernetes/helm	[no test files]
?   	github.com/kubeshark/kubeshark/misc	[no test files]
?   	github.com/kubeshark/kubeshark/misc/fsUtils	[no test files]
?   	github.com/kubeshark/kubeshark/misc/version	[no test files]
?   	github.com/kubeshark/kubeshark/semver	[no test files]
?   	github.com/kubeshark/kubeshark/utils	[no test files]
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- kubeshark

---

Error logs: `aarch64-darwin`

kubeshark
<pre>github.com/kubeshark/kubeshark/cmd.TestMCP_ToolsList_WithHubBackend(0x5acebc9c0b48)
	github.com/kubeshark/kubeshark/cmd/mcp_test.go:165 +0x40
testing.tRunner(0x5acebc9c0b48, 0x103f15c28)
	testing/testing.go:2036 +0xc4
created by testing.(*T).Run in goroutine 1
	testing/testing.go:2101 +0x3a8
FAIL	github.com/kubeshark/kubeshark/cmd	0.083s
ok  	github.com/kubeshark/kubeshark/config	0.017s
?   	github.com/kubeshark/kubeshark/config/configStructs	[no test files]
?   	github.com/kubeshark/kubeshark/debounce	[no test files]
?   	github.com/kubeshark/kubeshark/errormessage	[no test files]
?   	github.com/kubeshark/kubeshark/internal/connect	[no test files]
?   	github.com/kubeshark/kubeshark/kubernetes	[no test files]
?   	github.com/kubeshark/kubeshark/kubernetes/helm	[no test files]
?   	github.com/kubeshark/kubeshark/misc	[no test files]
?   	github.com/kubeshark/kubeshark/misc/fsUtils	[no test files]
?   	github.com/kubeshark/kubeshark/misc/version	[no test files]
?   	github.com/kubeshark/kubeshark/semver	[no test files]
?   	github.com/kubeshark/kubeshark/utils	[no test files]
FAIL</pre>
