From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llama-swap: 176 -> 182
Date: Sat, 10 Jan 2026 16:29:07 +0000
Message-ID: <477972.c3733167599@nixpkgs.nixlore.dev>
In-Reply-To: <477972@nixpkgs.nixlore.dev>
References: <477972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477972#issuecomment-3733167599
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 477972`
Commit: [`7fe87ba2c0203bae32fe651be5161e8f1eaf90ad`](https://github.com/NixOS/nixpkgs/commit/7fe87ba2c0203bae32fe651be5161e8f1eaf90ad) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7fe87ba2c0203bae32fe651be5161e8f1eaf90ad..pull/477972/head))
Merge: [`6d93be10b73a17affb544c6886ee7a9d635f8da0`](https://github.com/NixOS/nixpkgs/commit/6d93be10b73a17affb544c6886ee7a9d635f8da0)

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/20881000935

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
<pre>        	Error Trace:	/nix/build/nix-24256-2551030162/source/proxy/process_test.go:529
        	Error:      	Expected nil, but got: &amp;errors.errorString{s:&quot;health check timed out after 5s&quot;}
        	Test:       	TestProcess_ReverseProxyPanicIsHandled
    process_test.go:530:
        	Error Trace:	/nix/build/nix-24256-2551030162/source/proxy/process_test.go:530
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
FAIL	github.com/mostlygeek/llama-swap/proxy	24.542s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- llama-swap
- llama-swap.wol
