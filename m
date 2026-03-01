From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/14]_hare,harec:_0.24.2_=E2=86=92_0.26.0,_adopt?=
Date: Sun, 01 Mar 2026 11:31:59 +0000
Message-ID: <495479.c3979792456@nixpkgs.nixlore.dev>
In-Reply-To: <495479@nixpkgs.nixlore.dev>
References: <495479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495479#issuecomment-3979792456
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 495479`
Commit: [`254d741fe237e16e3f47d0df0f4dd4e990fd60dd`](https://github.com/NixOS/nixpkgs/commit/254d741fe237e16e3f47d0df0f4dd4e990fd60dd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/254d741fe237e16e3f47d0df0f4dd4e990fd60dd..pull/495479/head))
Merge: [`04521f6fe7754bce11ee8a3ecf28b808c08a78d6`](https://github.com/NixOS/nixpkgs/commit/04521f6fe7754bce11ee8a3ecf28b808c08a78d6)

Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/22542436174

---
### `x86_64-linux`

  :x: 1 package failed to build:

- hareThirdParty.hare-png

  :white_check_mark: 17 packages built:

- bonsai
- hare
- hare.man
- hareHook
- hareThirdParty.hare-compress
- hareThirdParty.hare-ev
- hareThirdParty.hare-json
- hareThirdParty.hare-ssh
- hareThirdParty.hare-toml
- harec
- haredo
- haredo.man
- haredoc
- haredoc.man
- himitsu
- treecat
- treecat.man

---

Error logs: `x86_64-linux`

hareThirdParty.hare-png
<pre>102 |		let pixbuf: []u8 = alloc([0...], decoder_bufsiz(&amp;ihdr));
    |	           ^

image/png/load.ha:30:12: error: Initializer of type (nomem | []u8) is not assignable to binding type []u8

30 |		let pixbuf: []u8 = alloc([0...], decoder_bufsiz(&amp;ihdr));
   |	           ^

image/png/load.ha:49:70: error: rvalue type ((nomem | []u32)) is not assignable to lvalue ([]u32)

49 |				palette = alloc([0...], plte_ncolors(&amp;plte));
   |	                                                                     ^

image/png/plte.ha:83:12: error: Initializer of type (nomem | []u32) is not assignable to binding type []u32

83 |		let buf: []u32 = alloc([0...], plte_ncolors(&amp;plte));
   |	           ^

/nix/store/qihhz65dp11y2yvcp9aka1v6kgwl4fp1-harec-0.26.0/bin/harec for image::png (/build/source/image/png) exited with status 4
make: *** [Makefile:17: check] Error 255</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- hareThirdParty.hare-png

  :white_check_mark: 17 packages built:

- bonsai
- hare
- hare.man
- hareHook
- hareThirdParty.hare-compress
- hareThirdParty.hare-ev
- hareThirdParty.hare-json
- hareThirdParty.hare-ssh
- hareThirdParty.hare-toml
- harec
- haredo
- haredo.man
- haredoc
- haredoc.man
- himitsu
- treecat
- treecat.man

---

Error logs: `aarch64-linux`

hareThirdParty.hare-png
<pre>102 |		let pixbuf: []u8 = alloc([0...], decoder_bufsiz(&amp;ihdr));
    |	           ^

image/png/load.ha:30:12: error: Initializer of type (nomem | []u8) is not assignable to binding type []u8

30 |		let pixbuf: []u8 = alloc([0...], decoder_bufsiz(&amp;ihdr));
   |	           ^

image/png/load.ha:49:70: error: rvalue type ((nomem | []u32)) is not assignable to lvalue ([]u32)

49 |				palette = alloc([0...], plte_ncolors(&amp;plte));
   |	                                                                     ^

image/png/plte.ha:83:12: error: Initializer of type (nomem | []u32) is not assignable to binding type []u32

83 |		let buf: []u32 = alloc([0...], plte_ncolors(&amp;plte));
   |	           ^

/nix/store/z4sj1p1mncfsgh3hd8rhyaw0sq9jc045-harec-0.26.0/bin/harec for image::png (/build/source/image/png) exited with status 4
make: *** [Makefile:17: check] Error 255</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
