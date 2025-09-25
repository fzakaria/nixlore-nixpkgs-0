From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-swap: 156 -> 165
Date: Thu, 25 Sep 2025 11:08:50 +0000
Message-ID: <445207.c3333437876@nixpkgs.nixlore.dev>
In-Reply-To: <445207@nixpkgs.nixlore.dev>
References: <445207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445207#issuecomment-3333437876
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 445207`
Commit: [`41950148756801c97f5f4978026bb38a18eeec3a`](https://github.com/NixOS/nixpkgs/commit/41950148756801c97f5f4978026bb38a18eeec3a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/41950148756801c97f5f4978026bb38a18eeec3a..pull/445207/head))
Merge: [`6770fc8a8effefdf3ebf85b10b922f6f417119eb`](https://github.com/NixOS/nixpkgs/commit/6770fc8a8effefdf3ebf85b10b922f6f417119eb)

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/18005273249

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- llama-swap

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- llama-swap

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- llama-swap

---

Error logs: `x86_64-darwin`

llama-swap
<pre>        	            	+++ Actual
        	            	@@ -1,2 +1,2 @@
        	            	-(proxy.ProcessState) (len=5) &quot;ready&quot;
        	            	+(proxy.ProcessState) (len=7) &quot;stopped&quot;

        	Test:       	TestProcess_AutomaticallyStartsUpstream
    process_test.go:46:
        	Error Trace:	/nix/build/nix-11885-2924961534/source/proxy/process_test.go:46
        	Error:      	Not equal:
        	            	expected: 200
        	            	actual  : 502
        	Test:       	TestProcess_AutomaticallyStartsUpstream
        	Messages:   	Expected status code 200, got 502
    process_test.go:47:
        	Error Trace:	/nix/build/nix-11885-2924961534/source/proxy/process_test.go:47
        	Error:      	&quot;unable to start process: health check timed out after 5s\n&quot; does not contain &quot;testing91931&quot;
        	Test:       	TestProcess_AutomaticallyStartsUpstream
FAIL
FAIL	github.com/mostlygeek/llama-swap/proxy	41.752s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- llama-swap
