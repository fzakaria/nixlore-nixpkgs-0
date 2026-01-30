From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-swap: 183 -> 186
Date: Fri, 30 Jan 2026 21:03:02 +0000
Message-ID: <482212.c3825715468@nixpkgs.nixlore.dev>
In-Reply-To: <482212@nixpkgs.nixlore.dev>
References: <482212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482212#issuecomment-3825715468
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 482212`
Commit: [`f26281af3f2e18227d74a5b1a1f329ee9474d2ab`](https://github.com/NixOS/nixpkgs/commit/f26281af3f2e18227d74a5b1a1f329ee9474d2ab) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f26281af3f2e18227d74a5b1a1f329ee9474d2ab..pull/482212/head))
Merge: [`949603d97966b2ffc0530ec1e2606a5ec3809450`](https://github.com/NixOS/nixpkgs/commit/949603d97966b2ffc0530ec1e2606a5ec3809450)

Logs: https://github.com/bachp/nixpkgs-review-gha/actions/runs/21530287977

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
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- llama-swap
- llama-swap.wol

---

Error logs: `x86_64-darwin`

llama-swap
<pre>        	Error Trace:	/nix/build/nix-37751-3237894664/source/proxy/process_test.go:529
        	Error:      	Expected nil, but got: &amp;errors.errorString{s:&quot;health check timed out after 5s&quot;}
        	Test:       	TestProcess_ReverseProxyPanicIsHandled
    process_test.go:530:
        	Error Trace:	/nix/build/nix-37751-3237894664/source/proxy/process_test.go:530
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
FAIL	github.com/mostlygeek/llama-swap/proxy	25.139s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- llama-swap
- llama-swap.wol
