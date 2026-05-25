From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: drop/fix packages with 404 github repo
Date: Mon, 25 May 2026 12:44:53 +0000
Message-ID: <523922.c4534352664@nixpkgs.nixlore.dev>
In-Reply-To: <523922@nixpkgs.nixlore.dev>
References: <523922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523922#issuecomment-4534352664
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

steghide failure seem unrelated

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523922`
Commit: [`3f28cad669757f41f316f7d3e36676bee83d99a4`](https://github.com/NixOS/nixpkgs/commit/3f28cad669757f41f316f7d3e36676bee83d99a4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3f28cad669757f41f316f7d3e36676bee83d99a4..pull/523922/head))
Merge: [`2d59c415415f7aacd7dd5df6e4c8187e269f8eb0`](https://github.com/NixOS/nixpkgs/commit/2d59c415415f7aacd7dd5df6e4c8187e269f8eb0)

Logs: https://github.com/kybe236/nixpkgs-review-gha/actions/runs/26400636691

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 7 packages built:

- emplace
- git-ps-rs
- hackedbox
- mcaimi-st
- proxyauth
- steghide
- ttylog

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 7 packages built:

- emplace
- git-ps-rs
- hackedbox
- mcaimi-st
- proxyauth
- steghide
- ttylog

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- steghide

  :white_check_mark: 3 packages built:

- emplace
- git-ps-rs
- hackedbox

---

steghide
<pre>intl-compat.c:76:11: error: unknown type name &#x27;msgid1&#x27;
   76 | ngettext (msgid1, msgid2, n)
      |           ^
intl-compat.c:76:19: error: unknown type name &#x27;msgid2&#x27;
   76 | ngettext (msgid1, msgid2, n)
      |                   ^
intl-compat.c:76:27: error: unknown type name &#x27;n&#x27;
   76 | ngettext (msgid1, msgid2, n)
      |                           ^
intl-compat.c:76:29: error: expected &#x27;;&#x27; after top level declarator
   76 | ngettext (msgid1, msgid2, n)
      |                             ^
      |                             ;
fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 errors generated.
make[2]: *** [Makefile:94: intl-compat.o] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-45401-2759730374/source/src/intl&#x27;
make[1]: *** [Makefile:511: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-45401-2759730374/source/src&#x27;
make: *** [Makefile:416: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- steghide

  :white_check_mark: 3 packages built:

- emplace
- git-ps-rs
- hackedbox

---

steghide
<pre>intl-compat.c:76:11: error: unknown type name &#x27;msgid1&#x27;
   76 | ngettext (msgid1, msgid2, n)
      |           ^
intl-compat.c:76:19: error: unknown type name &#x27;msgid2&#x27;
   76 | ngettext (msgid1, msgid2, n)
      |                   ^
intl-compat.c:76:27: error: unknown type name &#x27;n&#x27;
   76 | ngettext (msgid1, msgid2, n)
      |                           ^
intl-compat.c:76:29: error: expected &#x27;;&#x27; after top level declarator
   76 | ngettext (msgid1, msgid2, n)
      |                             ^
      |                             ;
fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 errors generated.
make[2]: *** [Makefile:94: intl-compat.o] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-22995-1083985159/source/src/intl&#x27;
make[1]: *** [Makefile:511: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-22995-1083985159/source/src&#x27;
make: *** [Makefile:416: all] Error 2</pre>
