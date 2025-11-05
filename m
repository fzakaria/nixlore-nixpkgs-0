From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rare-regex: add liberodark to maintainers
Date: Wed, 05 Nov 2025 00:34:15 +0000
Message-ID: <458420.c3488564688@nixpkgs.nixlore.dev>
In-Reply-To: <458420@nixpkgs.nixlore.dev>
References: <458420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458420#issuecomment-3488564688
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 458420`
Commit: [`ee37f39b56b9943646f1faf3cf0ab57eed76ce9a`](https://github.com/NixOS/nixpkgs/commit/ee37f39b56b9943646f1faf3cf0ab57eed76ce9a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ee37f39b56b9943646f1faf3cf0ab57eed76ce9a..pull/458420/head))
Merge: [`22a7e893868875a526b21e5397903d12dd0d0786`](https://github.com/NixOS/nixpkgs/commit/22a7e893868875a526b21e5397903d12dd0d0786)

Logs: https://github.com/liberodark/nixpkgs-review-gha/actions/runs/19086997915

---
### `x86_64-linux`

  :x: 1 package failed to build:

- rare-regex

---

Error logs: `x86_64-linux`

rare-regex
<pre>        	Test:       	TestNoMountTraverseWithSymlink
    globExpand_test.go:262:
        	Error Trace:	globExpand_test.go:314
        	            				globExpand_test.go:262
        	Error:      	&quot;/build/TestNoMountTraverseWithSymlink2126804140/001/dev/tty&quot; should not contain &quot;dev&quot;
        	Test:       	TestNoMountTraverseWithSymlink
    globExpand_test.go:262:
        	Error Trace:	globExpand_test.go:314
        	            				globExpand_test.go:262
        	Error:      	&quot;/build/TestNoMountTraverseWithSymlink2126804140/001/dev/urandom&quot; should not contain &quot;dev&quot;
        	Test:       	TestNoMountTraverseWithSymlink
    globExpand_test.go:262:
        	Error Trace:	globExpand_test.go:314
        	            				globExpand_test.go:262
        	Error:      	&quot;/build/TestNoMountTraverseWithSymlink2126804140/001/dev/zero&quot; should not contain &quot;dev&quot;
        	Test:       	TestNoMountTraverseWithSymlink
already traversed symlink /build/TestNoDoubleTraverseSymlink4039587775/001/op2 in /build/TestNoDoubleTraverseSymlink4039587775/001/op1
FAIL
FAIL	github.com/zix99/rare/pkg/extractor/dirwalk	0.011s
FAIL</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- rare-regex

---

Error logs: `aarch64-linux`

rare-regex
<pre>        	Test:       	TestNoMountTraverseWithSymlink
    globExpand_test.go:262:
        	Error Trace:	globExpand_test.go:314
        	            				globExpand_test.go:262
        	Error:      	&quot;/build/TestNoMountTraverseWithSymlink4107902660/001/dev/tty&quot; should not contain &quot;dev&quot;
        	Test:       	TestNoMountTraverseWithSymlink
    globExpand_test.go:262:
        	Error Trace:	globExpand_test.go:314
        	            				globExpand_test.go:262
        	Error:      	&quot;/build/TestNoMountTraverseWithSymlink4107902660/001/dev/urandom&quot; should not contain &quot;dev&quot;
        	Test:       	TestNoMountTraverseWithSymlink
    globExpand_test.go:262:
        	Error Trace:	globExpand_test.go:314
        	            				globExpand_test.go:262
        	Error:      	&quot;/build/TestNoMountTraverseWithSymlink4107902660/001/dev/zero&quot; should not contain &quot;dev&quot;
        	Test:       	TestNoMountTraverseWithSymlink
already traversed symlink /build/TestNoDoubleTraverseSymlink3408317984/001/op2 in /build/TestNoDoubleTraverseSymlink3408317984/001/op1
FAIL
FAIL	github.com/zix99/rare/pkg/extractor/dirwalk	0.007s
FAIL</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- rare-regex

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- rare-regex
