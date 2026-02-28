From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superfile: 1.3.3 -> 1.6.0
Date: Sat, 28 Feb 2026 23:05:15 +0000
Message-ID: <450661.c3978405205@nixpkgs.nixlore.dev>
In-Reply-To: <450661@nixpkgs.nixlore.dev>
References: <450661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450661#issuecomment-3978405205
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 450661`
Commit: [`5257fb62b15a8d20c247c338fa1b27d2ce906429`](https://github.com/NixOS/nixpkgs/commit/5257fb62b15a8d20c247c338fa1b27d2ce906429) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5257fb62b15a8d20c247c338fa1b27d2ce906429..pull/450661/head))
Merge: [`49feeb3016050a80cc53f5fe7bcbdce0c2250dfd`](https://github.com/NixOS/nixpkgs/commit/49feeb3016050a80cc53f5fe7bcbdce0c2250dfd)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/22530751225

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

  :white_check_mark: 1 package built:

- superfile

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- superfile

---

Error logs: `aarch64-darwin`

superfile
<pre>	/nix/build/nix-5787-2327083885/source/src/internal/test_utils_teaprog.go:47 +0x28
created by github.com/yorukot/superfile/src/internal.(*TeaProg).StartEventLoop in goroutine 136
	/nix/build/nix-5787-2327083885/source/src/internal/test_utils_teaprog.go:46 +0x5c
--- FAIL: TestPasteItem (2.09s)
    --- FAIL: TestPasteItem/Multiple_Items_Copy_and_Paste (2.01s)
        handle_file_operation_test.go:324:
            	Error Trace:	/nix/build/nix-5787-2327083885/source/src/internal/test_utils.go:171
            	            				/nix/build/nix-5787-2327083885/source/src/internal/handle_file_operation_test.go:324
            	Error:      	Condition never satisfied
            	Test:       	TestPasteItem/Multiple_Items_Copy_and_Paste
            	Messages:   	multi1.txt should exist in destination
        handle_file_operation_test.go:324:
            	Error Trace:	/nix/build/nix-5787-2327083885/source/src/internal/test_utils.go:171
            	            				/nix/build/nix-5787-2327083885/source/src/internal/handle_file_operation_test.go:324
            	Error:      	Condition never satisfied
            	Test:       	TestPasteItem/Multiple_Items_Copy_and_Paste
            	Messages:   	multi2.txt should exist in destination
FAIL
FAIL	github.com/yorukot/superfile/src/internal	2.673s
FAIL</pre>
