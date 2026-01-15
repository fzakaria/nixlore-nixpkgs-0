From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-swap: 182 -> 183
Date: Thu, 15 Jan 2026 16:56:23 +0000
Message-ID: <480125.c3755900947@nixpkgs.nixlore.dev>
In-Reply-To: <480125@nixpkgs.nixlore.dev>
References: <480125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480125#issuecomment-3755900947
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 480125`
Commit: [`272cbd8a5e1387839fa2654f5a32a9e2347bb32d`](https://github.com/NixOS/nixpkgs/commit/272cbd8a5e1387839fa2654f5a32a9e2347bb32d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/272cbd8a5e1387839fa2654f5a32a9e2347bb32d..pull/480125/head))
Merge: [`73b264a5c55939d9db0b5cddda01952ed411dad8`](https://github.com/NixOS/nixpkgs/commit/73b264a5c55939d9db0b5cddda01952ed411dad8)

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/21038979373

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
<pre>        	Error Trace:	/nix/build/nix-7995-3761478125/source/proxy/process_test.go:529
        	Error:      	Expected nil, but got: &amp;errors.errorString{s:&quot;health check timed out after 5s&quot;}
        	Test:       	TestProcess_ReverseProxyPanicIsHandled
    process_test.go:530:
        	Error Trace:	/nix/build/nix-7995-3761478125/source/proxy/process_test.go:530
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
FAIL	github.com/mostlygeek/llama-swap/proxy	25.425s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- llama-swap
- llama-swap.wol
