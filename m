From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/14]_hare,harec:_0.24.2_=E2=86=92_0.26.0,_adopt?=
Date: Sun, 01 Mar 2026 11:24:52 +0000
Message-ID: <495479.c3979782707@nixpkgs.nixlore.dev>
In-Reply-To: <495479@nixpkgs.nixlore.dev>
References: <495479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495479#issuecomment-3979782707
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 495479`
Commit: [`619d1ee28d8a0882001b6fd108ba4c0f856cc218`](https://github.com/NixOS/nixpkgs/commit/619d1ee28d8a0882001b6fd108ba4c0f856cc218) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/619d1ee28d8a0882001b6fd108ba4c0f856cc218..pull/495479/head))
Merge: [`3fc667153a302872ab82f0d14b53ca9f9c98c74e`](https://github.com/NixOS/nixpkgs/commit/3fc667153a302872ab82f0d14b53ca9f9c98c74e)

Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/22542332820

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- bonsai
- hareThirdParty.hare-png

  :white_check_mark: 16 packages built:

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

bonsai
<pre>67 |		defer free(concated);
   |	                           ^

bonsai/transition_context.ha:69:40: error: Argument type (str | nomem) is not assignable to parameter type str

69 |		return shlex::quotestr(concated);
   |	                                       ^

bonsai/transition_context.ha:74:25: error: Can only index into array or slice object, but got tagged union

74 |		return (literals[0], literals[1]);
   |	                        ^

bonsai/transition_context.ha:74:38: error: Can only index into array or slice object, but got tagged union

74 |		return (literals[0], literals[1]);
   |	                                     ^

/nix/store/qihhz65dp11y2yvcp9aka1v6kgwl4fp1-harec-0.26.0/bin/harec for bonsai (/build/source/bonsai) exited with status 4
make: *** [Makefile:18: bonsaid] Error 255</pre>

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

  :x: 2 packages failed to build:

- bonsai
- hareThirdParty.hare-png

  :white_check_mark: 16 packages built:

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

bonsai
<pre>67 |		defer free(concated);
   |	                           ^

bonsai/transition_context.ha:69:40: error: Argument type (str | nomem) is not assignable to parameter type str

69 |		return shlex::quotestr(concated);
   |	                                       ^

bonsai/transition_context.ha:74:25: error: Can only index into array or slice object, but got tagged union

74 |		return (literals[0], literals[1]);
   |	                        ^

bonsai/transition_context.ha:74:38: error: Can only index into array or slice object, but got tagged union

74 |		return (literals[0], literals[1]);
   |	                                     ^

/nix/store/z4sj1p1mncfsgh3hd8rhyaw0sq9jc045-harec-0.26.0/bin/harec for bonsai (/build/source/bonsai) exited with status 4
make: *** [Makefile:18: bonsaid] Error 255</pre>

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
