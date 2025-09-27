From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tetrix: init at 2.5
Date: Sat, 27 Sep 2025 20:26:42 +0000
Message-ID: <446648.c3342025569@nixpkgs.nixlore.dev>
In-Reply-To: <446648@nixpkgs.nixlore.dev>
References: <446648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446648#issuecomment-3342025569
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 446648`
Commit: [`734523ad2e956b35256c007f062ed30698325b46`](https://github.com/NixOS/nixpkgs/commit/734523ad2e956b35256c007f062ed30698325b46) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/734523ad2e956b35256c007f062ed30698325b46..pull/446648/head))
Merge: [`6886542a6faf22373d6e5ddd2176339d4d9e4718`](https://github.com/NixOS/nixpkgs/commit/6886542a6faf22373d6e5ddd2176339d4d9e4718)

Logs: https://github.com/Zaczero/nixpkgs-review-gha/actions/runs/18064367726

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- tetrix

---

Error logs: `x86_64-darwin`

tetrix
<pre>   73 | extern bool IS_FREE();
      |             ^
tet.c:455:6: note: conflicting prototype is here
  455 | bool IS_FREE(int x, int y) {
      |      ^
tet.c:500:11: warning: passing arguments to &#x27;PUTCH&#x27; without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
  500 |                                         PUTCH(MINX + x, MINY + y, BRITE_CHAR);
      |                                              ^
tet.c:504:11: warning: passing arguments to &#x27;PUTCH&#x27; without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
  504 |                                         PUTCH(MINX + x, MINY + y, NO_CHAR);
      |                                              ^
tet.c:514:9: warning: passing arguments to &#x27;PUTCH&#x27; without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
  514 |                         PUTCH(MINX + x, MINY + y, Temp[x][y]);
      |                              ^
7 warnings and 1 error generated.
make: *** [&lt;builtin&gt;: tet.o] Error 1
make: *** Waiting for unfinished jobs....
Source locally installed gems is ignoring #&lt;Bundler::StubSpecification name=rbs version=3.4.0 platform=ruby&gt; because it is missing extensions
Source locally installed gems is ignoring #&lt;Bundler::StubSpecification name=racc version=1.7.3 platform=ruby&gt; because it is missing extensions
Source locally installed gems is ignoring #&lt;Bundler::StubSpecification name=debug version=1.9.2 platform=ruby&gt; because it is missing extensions</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- tetrix

---

Error logs: `aarch64-darwin`

tetrix
<pre>   73 | extern bool IS_FREE();
      |             ^
tet.c:455:6: note: conflicting prototype is here
  455 | bool IS_FREE(int x, int y) {
      |      ^
tet.c:500:11: warning: passing arguments to &#x27;PUTCH&#x27; without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
  500 |                                         PUTCH(MINX + x, MINY + y, BRITE_CHAR);
      |                                              ^
tet.c:504:11: warning: passing arguments to &#x27;PUTCH&#x27; without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
  504 |                                         PUTCH(MINX + x, MINY + y, NO_CHAR);
      |                                              ^
tet.c:514:9: warning: passing arguments to &#x27;PUTCH&#x27; without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
  514 |                         PUTCH(MINX + x, MINY + y, Temp[x][y]);
      |                              ^
7 warnings and 1 error generated.
make: *** [&lt;builtin&gt;: tet.o] Error 1
make: *** Waiting for unfinished jobs....
Source locally installed gems is ignoring #&lt;Bundler::StubSpecification name=rbs version=3.4.0 platform=ruby&gt; because it is missing extensions
Source locally installed gems is ignoring #&lt;Bundler::StubSpecification name=racc version=1.7.3 platform=ruby&gt; because it is missing extensions
Source locally installed gems is ignoring #&lt;Bundler::StubSpecification name=debug version=1.9.2 platform=ruby&gt; because it is missing extensions</pre>
