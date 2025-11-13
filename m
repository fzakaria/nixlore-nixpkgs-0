From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llama-swap: 165 -> 172
Date: Thu, 13 Nov 2025 14:21:04 +0000
Message-ID: <454219.c3528053270@nixpkgs.nixlore.dev>
In-Reply-To: <454219@nixpkgs.nixlore.dev>
References: <454219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454219#issuecomment-3528053270
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454219`
Commit: [`cb3c7ee3e977471812bc0b620a6bd401d112572d`](https://github.com/NixOS/nixpkgs/commit/cb3c7ee3e977471812bc0b620a6bd401d112572d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cb3c7ee3e977471812bc0b620a6bd401d112572d..pull/454219/head))
Merge: [`03d23f5adbcddfc1bc33fe857fd13a3d6cee6b75`](https://github.com/NixOS/nixpkgs/commit/03d23f5adbcddfc1bc33fe857fd13a3d6cee6b75)

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/19334227390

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
<pre>        	Error Trace:	/nix/build/nix-8305-1384997367/source/proxy/process_test.go:525
        	Error:      	Expected nil, but got: &amp;errors.errorString{s:&quot;health check timed out after 5s&quot;}
        	Test:       	TestProcess_ReverseProxyPanicIsHandled
    process_test.go:526:
        	Error Trace:	/nix/build/nix-8305-1384997367/source/proxy/process_test.go:526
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
FAIL	github.com/mostlygeek/llama-swap/proxy	24.118s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- llama-swap
- llama-swap.wol
