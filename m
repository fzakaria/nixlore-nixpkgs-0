From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superfile: 1.3.3 -> 1.6.0
Date: Fri, 10 Oct 2025 22:59:39 +0000
Message-ID: <450661.c3392528647@nixpkgs.nixlore.dev>
In-Reply-To: <450661@nixpkgs.nixlore.dev>
References: <450661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450661#issuecomment-3392528647
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 450661`
Commit: [`ca65ed64dc813ba6e23c2d4cb9555fbdfa13aa3e`](https://github.com/NixOS/nixpkgs/commit/ca65ed64dc813ba6e23c2d4cb9555fbdfa13aa3e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ca65ed64dc813ba6e23c2d4cb9555fbdfa13aa3e..pull/450661/head))
Merge: [`0b364c7d1f6d7eab5148079507840b8b1728008d`](https://github.com/NixOS/nixpkgs/commit/0b364c7d1f6d7eab5148079507840b8b1728008d)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18419418677

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- superfile

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- superfile

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- superfile

---

Error logs: `x86_64-darwin`

superfile
<pre>            	Error:      	Condition never satisfied
            	Test:       	TestZoxide/Zoxide_tracking_and_navigation
            	Messages:   	dir2 should be found by zoxide UI search
        model_zoxide_test.go:75:
            	Error Trace:	/nix/build/nix-28594-3200637410/source/src/internal/model_zoxide_test.go:75
            	Error:      	Not equal:
            	            	expected: &quot;/nix/build/nix-28594-3200637410/spf_testdir/TestZoxide/dir2&quot;
            	            	actual  : &quot;/nix/build/nix-28594-3200637410/spf_testdir/TestZoxide/dir3&quot;

            	            	Diff:
            	            	--- Expected
            	            	+++ Actual
            	            	@@ -1 +1 @@
            	            	-/nix/build/nix-28594-3200637410/spf_testdir/TestZoxide/dir2
            	            	+/nix/build/nix-28594-3200637410/spf_testdir/TestZoxide/dir3
            	Test:       	TestZoxide/Zoxide_tracking_and_navigation
            	Messages:   	Should navigate back to dir2 after zoxide selection
FAIL
FAIL	github.com/yorukot/superfile/src/internal	4.946s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- superfile

---

Error logs: `aarch64-darwin`

superfile
<pre>Building subPackage ./src/pkg/string_function
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
--- FAIL: TestFileDelete (1.05s)
    --- FAIL: TestFileDelete/Move_to_trash (1.02s)
        model_file_operations_test.go:255:
            	Error Trace:	/nix/build/nix-10732-157683325/source/src/internal/model_file_operations_test.go:255
            	Error:      	Condition never satisfied
            	Test:       	TestFileDelete/Move_to_trash
            	Messages:   	File never removed from original location
        model_file_operations_test.go:263:
            	Error Trace:	/nix/build/nix-10732-157683325/source/src/internal/model_file_operations_test.go:263
            	Error:      	Not equal:
            	            	expected: false
            	            	actual  : true
            	Test:       	TestFileDelete/Move_to_trash
            	Messages:   	Existence in trash status should be expected only of not permanently deleted
FAIL
FAIL	github.com/yorukot/superfile/src/internal	1.582s
FAIL</pre>
