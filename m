From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-swap: 183 -> 199
Date: Thu, 26 Mar 2026 22:50:27 +0000
Message-ID: <502283.c4138825743@nixpkgs.nixlore.dev>
In-Reply-To: <502283@nixpkgs.nixlore.dev>
References: <502283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502283#issuecomment-4138825743
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#502283](https://github.com/NixOS/nixpkgs/pull/502283)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502283`
Commit: [`ff077fe943fab73adf58ad2f0f7650f49a1fda61`](https://github.com/NixOS/nixpkgs/commit/ff077fe943fab73adf58ad2f0f7650f49a1fda61) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ff077fe943fab73adf58ad2f0f7650f49a1fda61..pull/502283/head))
Merge: [`9ff9b3d2f94f6d639a682901f423859c85e1f02c`](https://github.com/NixOS/nixpkgs/commit/9ff9b3d2f94f6d639a682901f423859c85e1f02c)

Logs: https://github.com/Stebalien/nixpkgs-review-gha/actions/runs/23612029674

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- llama-swap
- llama-swap.wol

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- llama-swap
- llama-swap.wol

---
### `x86_64-darwin` (sandbox = false)

  :x: 2 packages failed to build:

- llama-swap
- llama-swap.wol

---

Error logs: `x86_64-darwin`

llama-swap
<pre>        	Error Trace:	/nix/build/nix-8814-2847431994/source/proxy/process_test.go:529
        	Error:      	Expected nil, but got: &amp;errors.errorString{s:&quot;health check timed out after 5s&quot;}
        	Test:       	TestProcess_ReverseProxyPanicIsHandled
    process_test.go:530:
        	Error Trace:	/nix/build/nix-8814-2847431994/source/proxy/process_test.go:530
        	Error:      	Not equal:
        	            	expected: &quot;ready&quot;
        	            	actual  : &quot;stopped&quot;

        	            	Diff:
        	            	--- Expected
        	            	+++ Actual
        	            	@@ -1,2 +1,2 @@
        	            	-(proxy.ProcessState) (len=5) &quot;ready&quot;
        	            	+(proxy.ProcessState) (len=7) &quot;stopped&quot;

        	Test:       	TestProcess_ReverseProxyPanicIsHandled
FAIL
FAIL	github.com/mostlygeek/llama-swap/proxy	26.902s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 2 packages built:

- llama-swap
- llama-swap.wol

---

- Sandbox is `false` for darwin tests to work around an issue with running `nixpkgs-review` in GHA.
- x86_64 darwin is still broken due to https://github.com/NixOS/nixpkgs/pull/483431
