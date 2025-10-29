From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sbcl on darwin
Date: Wed, 29 Oct 2025 11:12:06 +0000
Message-ID: <456347.c3460975753@nixpkgs.nixlore.dev>
In-Reply-To: <456347@nixpkgs.nixlore.dev>
References: <456347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456347#issuecomment-3460975753
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am now on staging branch
```
nix build .#sbcl
error: Cannot build '/nix/store/ybrdrv0dsxpnbbwnk4z4r90ccvjb5v8m-sbcl-2.5.9.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/jfi9ihzkwjhmfdfjlp4y5n4klcnislci-sbcl-2.5.9
       Last 25 log lines:
       >  Expected failure:   dynamic-extent.pure.lisp / AUTO-DX-RECURSIVE-REF.STACK-ALLOCATES
       >  Expected failure:   dynamic-extent.pure.lisp / AUTO-DX-RECURSIVE-REF-2.STACK-ALLOCATES
       >  Skipped (broken):   dynamic-extent.pure.lisp / PUSH+DX+MV-CALL
       >  Failure:            filesys.pure.lisp / (FILE-AUTHOR STRINGP)
       >  Failure:            filesys.pure.lisp / (FILE-WRITE-DATE INTEGERP)
       >  Skipped (broken):   gethash-concurrency.pure.lisp / (HASH-TABLE UNSYNCHRONIZED)
       >  Skipped (broken):   hash.pure.lisp / (HASH-TABLE GC-SMASHED-CELL-LIST)
       >  Expected failure:   hash.pure.lisp / SXHASH-ON-DISPLACED-STRING
       >  Skipped (broken):   map-refs.pure.lisp / MAP-REFERENCING-OBJS
       >  Expected failure:   selfbuild-output.pure.lisp / MAKE-LIST-%MAKE-LIST-NOT-CALLED
       >  Skipped (broken):   type.pure.lisp / (TYPE-DERIVATION LOGICAL-OPERATIONS SCALING)
       >  Expected failure:   block-compile.impure.lisp / BLOCK-COMPILE-TOP-LEVEL-CLOSURES.SAME-ENVIRONMENT.LOCAL-CALLS
       >  Expected failure:   compiler-2.impure.lisp / TOP-LEVEL-CLOSURE-SEPARATE-COMPONENT
       >  Expected failure:   compiler-2.impure.lisp / TOP-LEVEL-CLOSURE-SEPARATE-COMPONENT.2
       >  Expected failure:   full-eval.impure.lisp / INLINE-FUN-CAPTURES-DECL
       >  Expected failure:   reader.impure.lisp / (SHARP= EQUALP HASH-TABLE KEY)
       >  Expected failure:   reader.impure.lisp / (SHARP= MAKE-ARRAY DISPLACED-TO)
       >  Skipped (broken):   run-program.impure.lisp / (RUN-PROGRAM AUTOCLOSE-STREAMS)
       >  Skipped (broken):   run-program.impure.lisp / (RUN-PROGRAM PTY-STREAM)
       >  Expected failure:   traceroot.impure.lisp / (SEARCH-ROOTS STACK-INDIRECT)
       >  Expected failure:   traceroot.impure.lisp / TRACEROOT-COLLAPSE-LISTS
       >  Expected failure:   traceroot.impure.lisp / (SEARCH-ROOTS SIMPLE-FUN)
       >  Expected failure:   traceroot.impure.lisp / SEARCH-FOR-SYMBOL-NAME
       >  (68 tests skipped for this combination of platform and features)
       > test failed, expected 104 return code, got 1
       For full logs, run:
         nix log /nix/store/ybrdrv0dsxpnbbwnk4z4r90ccvjb5v8m-sbcl-2.5.9.drv
``` 
commit 951df5b81d54c7b9b9cb18810136603d12192e70
