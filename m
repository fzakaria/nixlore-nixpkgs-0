From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tetrix: init at 2.5
Date: Sat, 27 Sep 2025 20:56:53 +0000
Message-ID: <446648.c3342041949@nixpkgs.nixlore.dev>
In-Reply-To: <446648@nixpkgs.nixlore.dev>
References: <446648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446648#issuecomment-3342041949
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 446648`
Commit: [`512fab12dd3c5aec08da5ae20f3efd29b947c427`](https://github.com/NixOS/nixpkgs/commit/512fab12dd3c5aec08da5ae20f3efd29b947c427) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/512fab12dd3c5aec08da5ae20f3efd29b947c427..pull/446648/head))
Merge: [`722ba4a95548c7eee2189aeaa3707ba7d561b8cf`](https://github.com/NixOS/nixpkgs/commit/722ba4a95548c7eee2189aeaa3707ba7d561b8cf)

Logs: https://github.com/Zaczero/nixpkgs-review-gha/actions/runs/18064678298

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- tetrix

---

Error logs: `x86_64-darwin`

tetrix
<pre>  500 |                                         PUTCH(MINX + x, MINY + y, BRITE_CHAR);
      |                                              ^
tet.c:504:11: warning: passing arguments to &#x27;PUTCH&#x27; without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
  504 |                                         PUTCH(MINX + x, MINY + y, NO_CHAR);
      |                                              ^
tet.c:514:9: warning: passing arguments to &#x27;PUTCH&#x27; without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
  514 |                         PUTCH(MINX + x, MINY + y, Temp[x][y]);
      |                              ^
7 warnings generated.
cc -s MoveR.o MoveL.o DrawP.o AdvanceP.o Rotate.o Colors.o tet.o -lncurses -o tetrix
Source locally installed gems is ignoring #&lt;Bundler::StubSpecification name=rbs version=3.4.0 platform=ruby&gt; because it is missing extensions
Source locally installed gems is ignoring #&lt;Bundler::StubSpecification name=racc version=1.7.3 platform=ruby&gt; because it is missing extensions
Source locally installed gems is ignoring #&lt;Bundler::StubSpecification name=debug version=1.9.2 platform=ruby&gt; because it is missing extensions
ld: warning: option -s is obsolete and being ignored
Undefined symbols for architecture x86_64:
  &quot;_cuserid&quot;, referenced from:
      _ScoreIt in tet.o
ld: symbol(s) not found for architecture x86_64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:24: tetrix] Error 1</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- tetrix

---

Error logs: `aarch64-darwin`

tetrix
<pre>  500 |                                         PUTCH(MINX + x, MINY + y, BRITE_CHAR);
      |                                              ^
tet.c:504:11: warning: passing arguments to &#x27;PUTCH&#x27; without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
  504 |                                         PUTCH(MINX + x, MINY + y, NO_CHAR);
      |                                              ^
tet.c:514:9: warning: passing arguments to &#x27;PUTCH&#x27; without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
  514 |                         PUTCH(MINX + x, MINY + y, Temp[x][y]);
      |                              ^
7 warnings generated.
cc -s MoveR.o MoveL.o DrawP.o AdvanceP.o Rotate.o Colors.o tet.o -lncurses -o tetrix
Source locally installed gems is ignoring #&lt;Bundler::StubSpecification name=rbs version=3.4.0 platform=ruby&gt; because it is missing extensions
Source locally installed gems is ignoring #&lt;Bundler::StubSpecification name=racc version=1.7.3 platform=ruby&gt; because it is missing extensions
Source locally installed gems is ignoring #&lt;Bundler::StubSpecification name=debug version=1.9.2 platform=ruby&gt; because it is missing extensions
ld: warning: option -s is obsolete and being ignored
Undefined symbols for architecture arm64:
  &quot;_cuserid&quot;, referenced from:
      _ScoreIt in tet.o
ld: symbol(s) not found for architecture arm64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:24: tetrix] Error 1</pre>
