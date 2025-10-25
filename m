From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pslib: fix build
Date: Sat, 25 Oct 2025 19:55:57 +0000
Message-ID: <455608.c3447731010@nixpkgs.nixlore.dev>
In-Reply-To: <455608@nixpkgs.nixlore.dev>
References: <455608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455608#issuecomment-3447731010
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 455608`
Commit: [`a5f9102dcd20203a1afea4d5217ef768f4151158`](https://github.com/NixOS/nixpkgs/commit/a5f9102dcd20203a1afea4d5217ef768f4151158) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a5f9102dcd20203a1afea4d5217ef768f4151158..pull/455608/head))
Merge: [`4de73c4a2eaec4f5abbca71c890931cd464410b8`](https://github.com/NixOS/nixpkgs/commit/4de73c4a2eaec4f5abbca71c890931cd464410b8)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18807534863

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- gnudatalanguage
- pslib
- pslib.dev
- pslib.doc

---
### `aarch64-linux`

  :x: 1 package failed to build:

- gnudatalanguage

  :white_check_mark: 3 packages built:

- pslib
- pslib.dev
- pslib.doc

---

Error logs: `aarch64-linux`

gnudatalanguage
<pre>	192 - test_tag_names.pro (Subprocess aborted)
	193 - test_tiff.pro (Subprocess aborted)
	194 - test_total.pro (Subprocess aborted)
	195 - test_triangulate.pro (Subprocess aborted)
	196 - test_trired.pro (Subprocess aborted)
	197 - test_trisol.pro (Subprocess aborted)
	198 - test_tv.pro (Subprocess aborted)
	199 - test_typename.pro (Subprocess aborted)
	200 - test_voigt.pro (Subprocess aborted)
	201 - test_wavelet.pro (Subprocess aborted)
	202 - test_where.pro (Subprocess aborted)
	203 - test_window_background.pro (Subprocess aborted)
	204 - test_wordexp.pro (Subprocess aborted)
	205 - test_wordexp_null_string.pro (Subprocess aborted)
	206 - test_xdr.pro (Subprocess aborted)
	207 - test_xmlsax.pro (Subprocess aborted)
	208 - test_zeropoly.pro (Subprocess aborted)
	209 - test_write_csv.pro (Subprocess aborted)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- gnudatalanguage
- pslib
- pslib.dev
- pslib.doc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- gnudatalanguage
- pslib
- pslib.dev
- pslib.doc
