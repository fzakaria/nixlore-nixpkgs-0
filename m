From: "lesbiannix" <lesbiannix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: do not try to copy closure when running dry-build
Date: Fri, 19 Sep 2025 00:18:58 +0000
Message-ID: <444166.c3310071878@nixpkgs.nixlore.dev>
In-Reply-To: <444166@nixpkgs.nixlore.dev>
References: <444166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444166#issuecomment-3310071878
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 444166`
Commit: `74591064ed9172cbf9c5acd8895c5ae6aa27a60f`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- tests.devShellTools.nixos

  :white_check_mark: 1 test built:

- nixosTests.simple

  :white_check_mark: 6 packages built:

- nixos-rebuild-ng
- nixos-rebuild-ng.dist
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

---

Error logs: `x86_64-linux`

tests.devShellTools.nixos
<pre>docker # [  541.265407] df55a1b57a5c[894]:       &lt; lib/unistd.h-t2 &gt; lib/unistd.h-t3
docker # [  541.432784] df55a1b57a5c[894]: sed \
docker # [  541.470649] df55a1b57a5c[894]:       -e &#x27;s|@&#x27;&#x27;REPLACE_ACCESS&#x27;&#x27;@|0|g&#x27; \
docker # [  541.498498] df55a1b57a5c[894]:       -e &#x27;s|@&#x27;&#x27;REPLACE_CHOWN&#x27;&#x27;@|0|g&#x27; \
docker # [  541.531735] df55a1b57a5c[894]:       -e &#x27;s|@&#x27;&#x27;REPLACE_CLOSE&#x27;&#x27;@|0|g&#x27; \
docker # [  542.170552] df55a1b57a5c[894]:       -e &#x27;s|@&#x27;&#x27;REPLACE_COPY_FILE_RANGE&#x27;&#x27;@|0|g&#x27; \
docker # [  542.195698] df55a1b57a5c[894]:       -e &#x27;s|@&#x27;&#x27;REPLACE_DUP&#x27;&#x27;@|0|g&#x27; \
docker # [  542.219884] df55a1b57a5c[894]:       -e &#x27;s|@&#x27;&#x27;REPLACE_DUP2&#x27;&#x27;@|0|g&#x27; \
docker # [  542.231668] df55a1b57a5c[894]:       -e &#x27;s|@&#x27;&#x27;REPLACE_DUP3&#x27;&#x27;@|0|g&#x27; \
docker # [  542.258299] df55a1b57a5c[894]:       -e &#x27;s|@&#x27;&#x27;REPLACE_EXECL&#x27;&#x27;@|0|g&#x27; \
docker # [  542.281879] df55a1b57a5c[894]:       -e &#x27;s|@&#x27;&#x27;REPLACE_EXECLE&#x27;&#x27;@|0|g&#x27; \
docker # [  542.308150] df55a1b57a5c[894]:       -e &#x27;s|@&#x27;&#x27;REPLACE_EXECLP&#x27;&#x27;@|0|g&#x27; \
docker # [  542.335903] df55a1b57a5c[894]:       -e &#x27;s|@&#x27;&#x27;REPLACE_EXECV&#x27;&#x27;@|0|g&#x27; \
docker # [  542.363321] df55a1b57a5c[894]:       -e &#x27;s|@&#x27;&#x27;REPLACE_EXECVE&#x27;&#x27;@|0|g&#x27; \
docker # [  542.388295] df55a1b57a5c[894]:       -e &#x27;s|@&#x27;&#x27;REPLACE_EXECVP&#x27;&#x27;@|0|g&#x27; \
docker # [  542.419642] df55a1b57a5c[894]:       -e &#x27;s|@&#x27;&#x27;REPLACE_EXECVPE&#x27;&#x27;@|0|g&#x27; \
docker # [  542.433887] df55a1b57a5c[894]:       -e &#x27;s|@&#x27;&#x27;REPLACE_FACCESSAT&#x27;&#x27;@|0|g&#x27; \
docker # [  542.461405] df55a1b57a5c[894]:       -e &#x27;s|@&#x27;&#x27;REPLACE_FCHDIR&#x27;&#x27;@|0|g&#x27; \
docker # [  542.483541] df55a1b57a5c[894]:       -e &#x27;s|@&#x27;&#x27;REPLACE_FCHOWNAT&#x27;&#x27;@|0|g&#x27; \
docker # [  542.506718] df55a1b57a5c[894]:       -e &#x27;s|@&#x27;&#x27;REPLACE_FDATASYNC&#x27;&#x27;@|0|g&#x27; \</pre>
