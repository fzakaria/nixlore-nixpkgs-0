From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_shapelib:_1.6.2_=E2=86=92_1.6.3?=
Date: Fri, 10 Apr 2026 19:53:26 +0000
Message-ID: <508696.c4226378731@nixpkgs.nixlore.dev>
In-Reply-To: <508696@nixpkgs.nixlore.dev>
References: <508696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508696#issuecomment-4226378731
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 508696`
Commit: [`eadbefa672a6780cab460132e6c72ca38b2eb9df`](https://github.com/NixOS/nixpkgs/commit/eadbefa672a6780cab460132e6c72ca38b2eb9df) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eadbefa672a6780cab460132e6c72ca38b2eb9df..pull/508696/head))
Merge: [`88eedcd9bf6c1dc498de5e6af912be5e897007c1`](https://github.com/NixOS/nixpkgs/commit/88eedcd9bf6c1dc498de5e6af912be5e897007c1)

Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/24256141039

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- gpsbabel-gui
- gpsbabel-gui.doc

  :white_check_mark: 13 packages built:

- cyrus-imapd
- gnudatalanguage
- gpsbabel
- kdePackages.marble
- kdePackages.marble.debug
- kgeotag
- opencpn
- pytrainer
- pytrainer.dist
- shapelib
- tilemaker
- viking
- xastir

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- gpsbabel-gui
- gpsbabel-gui.doc

  :x: 1 package failed to build:

- gnudatalanguage

  :white_check_mark: 12 packages built:

- cyrus-imapd
- gpsbabel
- kdePackages.marble
- kdePackages.marble.debug
- kgeotag
- opencpn
- pytrainer
- pytrainer.dist
- shapelib
- tilemaker
- viking
- xastir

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
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- gnudatalanguage

  :white_check_mark: 7 packages built:

- gpsbabel
- gpsbabel-gui
- gpsbabel-gui.doc
- opencpn
- shapelib
- tilemaker
- viking

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- gnudatalanguage

  :white_check_mark: 7 packages built:

- gpsbabel
- gpsbabel-gui
- gpsbabel-gui.doc
- opencpn
- shapelib
- tilemaker
- viking
