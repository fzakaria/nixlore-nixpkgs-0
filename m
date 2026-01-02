From: "StarryReverie" <StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shntool: fix build with GCC 15, format and remove `rec`
Date: Fri, 02 Jan 2026 07:05:57 +0000
Message-ID: <476145.c3704639375@nixpkgs.nixlore.dev>
In-Reply-To: <476145@nixpkgs.nixlore.dev>
References: <476145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476145#issuecomment-3704639375
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476145`
Commit: [`357e27d307e1370a55430f05e7b426bc9a31cd68`](https://github.com/NixOS/nixpkgs/commit/357e27d307e1370a55430f05e7b426bc9a31cd68) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/357e27d307e1370a55430f05e7b426bc9a31cd68..pull/476145/head))
Merge: [`fda4ec35ccc49520be55ee7701f498079172a4dc`](https://github.com/NixOS/nixpkgs/commit/fda4ec35ccc49520be55ee7701f498079172a4dc)

Logs: https://github.com/StarryReverie/nixpkgs-review-gha/actions/runs/20652680641

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- flacon
- shntool

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- flacon
- shntool

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- shntool

---

Error logs: `x86_64-darwin`

shntool
<pre>In file included from core_convert.c:19:
In file included from ../include/shntool.h:30:
In file included from ../include/format.h:27:
In file included from ../include/module.h:27:
In file included from ../include/fileio.h:27:
../include/mode-types.h:33:3: error: unknown type name &#x27;bool&#x27;
   33 |   bool  const creates_files;      /* does this mode create output files? */
      |   ^
../include/mode-types.h:34:3: error: type name requires a specifier or qualifier
   34 |   bool (*run_main)(int,char **);  /* main() function for this mode */
      |   ^
../include/mode-types.h:34:10: error: type specifier missing, defaults to &#x27;int&#x27;; ISO C99 and later do not support implicit int [-Wimplicit-int]
   34 |   bool (*run_main)(int,char **);  /* main() function for this mode */
      |          ^
      |         int
fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 errors generated.
make[1]: *** [Makefile:311: core_convert.o] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-31691-1150038002/source/src&#x27;
make: *** [Makefile:249: all-recursive] Error 1</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- shntool

---

Error logs: `aarch64-darwin`

shntool
<pre>In file included from core_convert.c:19:
In file included from ../include/shntool.h:30:
In file included from ../include/format.h:27:
In file included from ../include/module.h:27:
In file included from ../include/fileio.h:27:
../include/mode-types.h:33:3: error: unknown type name &#x27;bool&#x27;
   33 |   bool  const creates_files;      /* does this mode create output files? */
      |   ^
../include/mode-types.h:34:3: error: type name requires a specifier or qualifier
   34 |   bool (*run_main)(int,char **);  /* main() function for this mode */
      |   ^
../include/mode-types.h:34:10: error: type specifier missing, defaults to &#x27;int&#x27;; ISO C99 and later do not support implicit int [-Wimplicit-int]
   34 |   bool (*run_main)(int,char **);  /* main() function for this mode */
      |          ^
      |         int
fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 errors generated.
make[1]: *** [Makefile:311: core_convert.o] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-7354-4229730745/source/src&#x27;
make: *** [Makefile:249: all-recursive] Error 1</pre>
