From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-swap: 156 -> 165
Date: Thu, 25 Sep 2025 12:15:34 +0000
Message-ID: <445207.c3333660587@nixpkgs.nixlore.dev>
In-Reply-To: <445207@nixpkgs.nixlore.dev>
References: <445207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445207#issuecomment-3333660587
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 445207`
Commit: [`f0507ea0002391e97f274598607fd31e656510fd`](https://github.com/NixOS/nixpkgs/commit/f0507ea0002391e97f274598607fd31e656510fd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f0507ea0002391e97f274598607fd31e656510fd..pull/445207/head))
Merge: [`801756afc3351751a0a2f72c1340ea7baf32cee0`](https://github.com/NixOS/nixpkgs/commit/801756afc3351751a0a2f72c1340ea7baf32cee0)

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/18006773565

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
<pre>        	Error:      	&quot;unable to start process: process was already starting but wound up in state stopped\n&quot; does not contain &quot;testing91931&quot;
        	Test:       	TestProcess_WaitOnMultipleStarts
        	Messages:   	Worker 4 got wrong message
    process_test.go:87:
        	Error Trace:	/nix/build/nix-7537-2760862276/source/proxy/process_test.go:87
        	Error:      	Not equal:
        	            	expected: &quot;ready&quot;
        	            	actual  : &quot;stopped&quot;

        	            	Diff:
        	            	--- Expected
        	            	+++ Actual
        	            	@@ -1,2 +1,2 @@
        	            	-(proxy.ProcessState) (len=5) &quot;ready&quot;
        	            	+(proxy.ProcessState) (len=7) &quot;stopped&quot;

        	Test:       	TestProcess_WaitOnMultipleStarts
FAIL
FAIL	github.com/mostlygeek/llama-swap/proxy	41.728s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- llama-swap
