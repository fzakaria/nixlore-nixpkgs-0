From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-swap: 156 -> 165
Date: Mon, 22 Sep 2025 13:04:00 +0000
Message-ID: <445207.c3318882897@nixpkgs.nixlore.dev>
In-Reply-To: <445207@nixpkgs.nixlore.dev>
References: <445207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445207#issuecomment-3318882897
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 445207`
Commit: [`f7091efa8a6b253880e47c89b6cb38015ae9ddb0`](https://github.com/NixOS/nixpkgs/commit/f7091efa8a6b253880e47c89b6cb38015ae9ddb0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f7091efa8a6b253880e47c89b6cb38015ae9ddb0..pull/445207/head))
Merge: [`8d1c1ccc32a1bd4fc845c4619635c37e49d50761`](https://github.com/NixOS/nixpkgs/commit/8d1c1ccc32a1bd4fc845c4619635c37e49d50761)

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/17915834091

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- llama-swap

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- llama-swap

---
### `x86_64-darwin` (sandbox = false)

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
        	Error Trace:	/nix/build/nix-8394-351459438/source/proxy/process_test.go:46
        	Error:      	Not equal:
        	            	expected: 200
        	            	actual  : 502
        	Test:       	TestProcess_AutomaticallyStartsUpstream
        	Messages:   	Expected status code 200, got 502
    process_test.go:47:
        	Error Trace:	/nix/build/nix-8394-351459438/source/proxy/process_test.go:47
        	Error:      	&quot;unable to start process: health check timed out after 5s\n&quot; does not contain &quot;testing91931&quot;
        	Test:       	TestProcess_AutomaticallyStartsUpstream
FAIL
FAIL	github.com/mostlygeek/llama-swap/proxy	41.513s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- llama-swap
