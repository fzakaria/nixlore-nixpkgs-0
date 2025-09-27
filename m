From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-fibers: 1.3.1 -> 1.4.1
Date: Sat, 27 Sep 2025 11:24:18 +0000
Message-ID: <446612.c3341547933@nixpkgs.nixlore.dev>
In-Reply-To: <446612@nixpkgs.nixlore.dev>
References: <446612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446612#issuecomment-3341547933
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 446612`
Commit: [`1459eaef8e9236c2949df897fa05d1aa6ec96dbc`](https://github.com/NixOS/nixpkgs/commit/1459eaef8e9236c2949df897fa05d1aa6ec96dbc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1459eaef8e9236c2949df897fa05d1aa6ec96dbc..pull/446612/head))
Merge: [`4d5b27eabbaa752b464733b941fec6f7c7300d82`](https://github.com/NixOS/nixpkgs/commit/4d5b27eabbaa752b464733b941fec6f7c7300d82)

Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/18059074618

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- gnu-shepherd
- guile-fibers
- guile-goblins

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- gnu-shepherd
- guile-fibers
- guile-goblins

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- guile-goblins

  :white_check_mark: 2 packages built:

- gnu-shepherd
- guile-fibers

---

Error logs: `x86_64-darwin`

guile-goblins
<pre>In ice-9/boot-9.scm:
  1755:12 14 (with-exception-handler _ _ #:unwind? _ # _)
In system/base/compile.scm:
    69:11 13 (_)
   190:11 12 (_ #&lt;closed: file 10c179ee0&gt;)
   352:28 11 (read-and-compile _ #:from _ #:to _ #:env _ # _ # _ # _)
   260:27 10 (_ #&lt;tree-il (seq (let (m) (m-1028007ac1c901d4-2) ((ca?&gt; ?)
In language/tree-il/analyze.scm:
     84:4  9 (analyze-tree (#&lt;&lt;tree-analysis&gt; down: #&lt;procedure ?&gt; ?) ?)
In srfi/srfi-1.scm:
   650:11  8 (for-each #&lt;procedure 10eafc7c0 at language/tree-il/an?&gt; ?)
In ice-9/vlist.scm:
   267:16  7 (vlist-fold #&lt;procedure 10eafc740 at ice-9/vlist.scm:3?&gt; ?)
In language/tree-il/analyze.scm:
   900:25  6 Exception thrown while printing backtrace:
In procedure bytevector-u8-ref: Argument 2 out of range: 194068

ice-9/boot-9.scm:1676:22: In procedure raise-exception:
In procedure bytevector-u8-ref: Argument 2 out of range: 194068
make: *** [Makefile:1592: goblins/inbox.go] Error 1</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- guile-goblins

  :white_check_mark: 2 packages built:

- gnu-shepherd
- guile-fibers

---

Error logs: `aarch64-darwin`

guile-goblins
<pre>In ice-9/boot-9.scm:
  1755:12 14 (with-exception-handler _ _ #:unwind? _ # _)
In system/base/compile.scm:
    69:11 13 (_)
   190:11 12 (_ #&lt;closed: file 100c0dee0&gt;)
   352:28 11 (read-and-compile _ #:from _ #:to _ #:env _ # _ # _ # _)
   260:27 10 (_ #&lt;tree-il (seq (let (m) (m-1028007ac1c901d4-2) ((ca?&gt; ?)
In language/tree-il/analyze.scm:
     84:4  9 (analyze-tree (#&lt;&lt;tree-analysis&gt; down: #&lt;procedure ?&gt; ?) ?)
In srfi/srfi-1.scm:
   650:11  8 (for-each #&lt;procedure 10355b100 at language/tree-il/an?&gt; ?)
In ice-9/vlist.scm:
   267:16  7 (vlist-fold #&lt;procedure 10355b080 at ice-9/vlist.scm:3?&gt; ?)
In language/tree-il/analyze.scm:
   900:25  6 Exception thrown while printing backtrace:
In procedure bytevector-u8-ref: Argument 2 out of range: 194068

ice-9/boot-9.scm:1676:22: In procedure raise-exception:
In procedure bytevector-u8-ref: Argument 2 out of range: 194068
make: *** [Makefile:1592: goblins/inbox.go] Error 1</pre>
