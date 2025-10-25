From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rare-regex: 0.4.4 -> 0.5.2
Date: Sat, 25 Oct 2025 12:57:04 +0000
Message-ID: <439399.c3446674067@nixpkgs.nixlore.dev>
In-Reply-To: <439399@nixpkgs.nixlore.dev>
References: <439399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439399#issuecomment-3446674067
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 439399`
Commit: `90f6538befd99d5cba874daaea22013cfbc55009`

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
        	Error:      	&quot;/build/TestNoMountTraverseWithSymlink2722675377/001/dev/kvm&quot; should not contain &quot;dev&quot;
        	Test:       	TestNoMountTraverseWithSymlink
    globExpand_test.go:262:
        	Error Trace:	globExpand_test.go:314
        	            				globExpand_test.go:262
        	Error:      	&quot;/build/TestNoMountTraverseWithSymlink2722675377/001/dev/zero&quot; should not contain &quot;dev&quot;
        	Test:       	TestNoMountTraverseWithSymlink
    globExpand_test.go:262:
        	Error Trace:	globExpand_test.go:314
        	            				globExpand_test.go:262
        	Error:      	&quot;/build/TestNoMountTraverseWithSymlink2722675377/001/dev/null&quot; should not contain &quot;dev&quot;
        	Test:       	TestNoMountTraverseWithSymlink
already traversed symlink /build/TestNoDoubleTraverseSymlink3230721653/001/op1 in /build/TestNoDoubleTraverseSymlink3230721653/001/op2
FAIL
FAIL	github.com/zix99/rare/pkg/extractor/dirwalk	0.009s
FAIL</pre>
