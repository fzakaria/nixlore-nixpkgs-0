From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dico: use pcre2
Date: Mon, 11 May 2026 22:57:05 +0000
Message-ID: <519184.c4425825342@nixpkgs.nixlore.dev>
In-Reply-To: <519184@nixpkgs.nixlore.dev>
References: <519184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519184#issuecomment-4425825342
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519184`
Commit: [`a50b490aba87f870dddbb30ae09e866c3a55f5bb`](https://github.com/NixOS/nixpkgs/commit/a50b490aba87f870dddbb30ae09e866c3a55f5bb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a50b490aba87f870dddbb30ae09e866c3a55f5bb..pull/519184/head))
Merge: [`3e9e5ad42515827edf7e418fa3fb6dea80e6a71a`](https://github.com/NixOS/nixpkgs/commit/3e9e5ad42515827edf7e418fa3fb6dea80e6a71a)

Logs: https://github.com/wishstudio/nixpkgs-review-gha/actions/runs/25701524413

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dico

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dico

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- dico

---

Error logs: `x86_64-darwin`

dico
<pre> 2233 | # define _GL_EXTERN_INLINE static _GL_UNUSED
      |                                   ^
../../include/prog/config.h:2007:20: note: expanded from macro &#x27;_GL_UNUSED&#x27;
 2007 | #define _GL_UNUSED _GL_ATTRIBUTE_MAYBE_UNUSED
      |                    ^
../../include/prog/config.h:1997:42: note: expanded from macro &#x27;_GL_ATTRIBUTE_MAYBE_UNUSED&#x27;
 1997 | #    define _GL_ATTRIBUTE_MAYBE_UNUSED [[__maybe_unused__]]
      |                                          ^
10 errors generated.
make[5]: *** [Makefile:2303: libgnu_la-bitrotate.lo] Error 1
make[5]: Leaving directory &#x27;/nix/build/nix-6155-540136167/dico-2.12/xdico/gnu&#x27;
make[4]: *** [Makefile:3188: all-recursive] Error 1
make[4]: Leaving directory &#x27;/nix/build/nix-6155-540136167/dico-2.12/xdico/gnu&#x27;
make[3]: *** [Makefile:2052: all] Error 2
make[3]: Leaving directory &#x27;/nix/build/nix-6155-540136167/dico-2.12/xdico/gnu&#x27;
make[2]: *** [Makefile:1682: all-recursive] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-6155-540136167/dico-2.12/xdico&#x27;
make[1]: *** [Makefile:2171: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-6155-540136167/dico-2.12&#x27;
make: *** [Makefile:1784: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- dico

---

Error logs: `aarch64-darwin`

dico
<pre> 2233 | # define _GL_EXTERN_INLINE static _GL_UNUSED
      |                                   ^
../../include/prog/config.h:2007:20: note: expanded from macro &#x27;_GL_UNUSED&#x27;
 2007 | #define _GL_UNUSED _GL_ATTRIBUTE_MAYBE_UNUSED
      |                    ^
../../include/prog/config.h:1997:42: note: expanded from macro &#x27;_GL_ATTRIBUTE_MAYBE_UNUSED&#x27;
 1997 | #    define _GL_ATTRIBUTE_MAYBE_UNUSED [[__maybe_unused__]]
      |                                          ^
10 errors generated.
make[5]: *** [Makefile:2303: libgnu_la-bitrotate.lo] Error 1
make[5]: Leaving directory &#x27;/nix/build/nix-9934-1390975715/dico-2.12/xdico/gnu&#x27;
make[4]: *** [Makefile:3188: all-recursive] Error 1
make[4]: Leaving directory &#x27;/nix/build/nix-9934-1390975715/dico-2.12/xdico/gnu&#x27;
make[3]: *** [Makefile:2052: all] Error 2
make[3]: Leaving directory &#x27;/nix/build/nix-9934-1390975715/dico-2.12/xdico/gnu&#x27;
make[2]: *** [Makefile:1682: all-recursive] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-9934-1390975715/dico-2.12/xdico&#x27;
make[1]: *** [Makefile:2171: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-9934-1390975715/dico-2.12&#x27;
make: *** [Makefile:1784: all] Error 2</pre>
