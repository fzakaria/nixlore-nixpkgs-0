From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rare-regex: add liberodark to maintainers
Date: Wed, 05 Nov 2025 09:21:55 +0000
Message-ID: <458420.c3490108719@nixpkgs.nixlore.dev>
In-Reply-To: <458420@nixpkgs.nixlore.dev>
References: <458420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458420#issuecomment-3490108719
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, sorry. This has a build failure.

Hi,

Yes that strange because have correctly build on my side 2 times.
I think is `nixpkgs-review-gha` is only specific test no work on it but is work on `nixpkgs-review`

```
        	Test:       	TestNoMountTraverseWithSymlink
    globExpand_test.go:262: 
        	Error Trace:	globExpand_test.go:314
        	            				globExpand_test.go:262
        	Error:      	"/build/TestNoMountTraverseWithSymlink2126804140/001/dev/tty" should not contain "dev"
        	Test:       	TestNoMountTraverseWithSymlink
    globExpand_test.go:262: 
        	Error Trace:	globExpand_test.go:314
        	            				globExpand_test.go:262
        	Error:      	"/build/TestNoMountTraverseWithSymlink2126804140/001/dev/urandom" should not contain "dev"
        	Test:       	TestNoMountTraverseWithSymlink
    globExpand_test.go:262: 
        	Error Trace:	globExpand_test.go:314
        	            				globExpand_test.go:262
        	Error:      	"/build/TestNoMountTraverseWithSymlink2126804140/001/dev/zero" should not contain "dev"
        	Test:       	TestNoMountTraverseWithSymlink
already traversed symlink /build/TestNoDoubleTraverseSymlink4039587775/001/op2 in /build/TestNoDoubleTraverseSymlink4039587775/001/op1
FAIL
FAIL	github.com/zix99/rare/pkg/extractor/dirwalk	0.011s
FAIL
```

Best Regards
