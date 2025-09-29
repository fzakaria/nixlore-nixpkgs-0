From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noxdir: init at 0.9.0
Date: Mon, 29 Sep 2025 06:46:36 +0000
Message-ID: <445937.c3345254416@nixpkgs.nixlore.dev>
In-Reply-To: <445937@nixpkgs.nixlore.dev>
References: <445937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445937#issuecomment-3345254416
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 445937`
Commit: [`929b1db4e492db658a91f70182f9807ffa1e7754`](https://github.com/NixOS/nixpkgs/commit/929b1db4e492db658a91f70182f9807ffa1e7754) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/929b1db4e492db658a91f70182f9807ffa1e7754..pull/445937/head))
Merge: [`106b24111c4f138066c5cda2f5fb15fcff4a21f3`](https://github.com/NixOS/nixpkgs/commit/106b24111c4f138066c5cda2f5fb15fcff4a21f3)

Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/18088089854

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- noxdir

---
### `aarch64-linux`

  :x: 1 package failed to build:

- noxdir

---

Error logs: `aarch64-linux`

noxdir
<pre>--- FAIL: TestTree_TraverseExclude (0.00s)
    --- PASS: TestTree_TraverseExclude/exclude:_noxdir_root_test_entry (0.00s)
    --- FAIL: TestTree_TraverseExclude/exclude:_level_1_1 (0.00s)
    --- FAIL: TestTree_TraverseExclude/exclude:_level_2 (0.00s)
    --- FAIL: TestTree_TraverseExclude/exclude:_level_3,level_1_4 (0.00s)
=== RUN   TestTree_TraverseAsync
    tree_test.go:169:
        	Error Trace:	github.com/crumbyte/noxdir/structure/tree_test.go:169
        	Error:      	Not equal:
        	            	expected: 0x4
        	            	actual  : 0x0
        	Test:       	TestTree_TraverseAsync
--- FAIL: TestTree_TraverseAsync (2.00s)
=== RUN   TestEntry_AddChild
--- PASS: TestEntry_AddChild (0.00s)
=== RUN   TestEntry_Diff
--- PASS: TestEntry_Diff (0.00s)
FAIL
FAIL	github.com/crumbyte/noxdir/structure	2.016s
FAIL</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- noxdir

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- noxdir
