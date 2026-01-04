From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llama-swap: 165 -> 176
Date: Sun, 04 Jan 2026 21:47:49 +0000
Message-ID: <466620.c3708454908@nixpkgs.nixlore.dev>
In-Reply-To: <466620@nixpkgs.nixlore.dev>
References: <466620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466620#issuecomment-3708454908
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466620`
Commit: [`ab961b8547947a2850bc9a95a30e4977b486f4ef`](https://github.com/NixOS/nixpkgs/commit/ab961b8547947a2850bc9a95a30e4977b486f4ef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ab961b8547947a2850bc9a95a30e4977b486f4ef..pull/466620/head))
Merge: [`27a6b35884caf5bb41d01aa308633fb0b8b383b0`](https://github.com/NixOS/nixpkgs/commit/27a6b35884caf5bb41d01aa308633fb0b8b383b0)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/20699476167

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- llama-swap
- llama-swap.wol

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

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
<pre>        	Error Trace:	/nix/build/nix-6732-2451010825/source/proxy/process_test.go:525
        	Error:      	Expected nil, but got: &amp;errors.errorString{s:&quot;health check timed out after 5s&quot;}
        	Test:       	TestProcess_ReverseProxyPanicIsHandled
    process_test.go:526:
        	Error Trace:	/nix/build/nix-6732-2451010825/source/proxy/process_test.go:526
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
FAIL	github.com/mostlygeek/llama-swap/proxy	23.612s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- llama-swap
- llama-swap.wol
