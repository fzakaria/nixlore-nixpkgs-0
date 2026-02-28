From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] banjorecomp: init at 1.0.1
Date: Sat, 28 Feb 2026 22:34:28 +0000
Message-ID: <483692.r3870867648@nixpkgs.nixlore.dev>
In-Reply-To: <483692@nixpkgs.nixlore.dev>
References: <483692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483692#pullrequestreview-3870867648
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built locally. Game playing great on x86_64-linux.

## `nixpkgs-review` result for [#483692](https://github.com/NixOS/nixpkgs/pull/483692)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 483692`
Commit: [`d05d78197efe7654b3503f765a342c850d5ad4c5`](https://github.com/NixOS/nixpkgs/commit/d05d78197efe7654b3503f765a342c850d5ad4c5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d05d78197efe7654b3503f765a342c850d5ad4c5..pull/483692/head))
Merge: [`9de6b50c6e00f99bbb098f72021185916199381b`](https://github.com/NixOS/nixpkgs/commit/9de6b50c6e00f99bbb098f72021185916199381b)

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/22530122946

---
### `x86_64-linux`

  :x: 1 package failed to build:

- banjorecomp

  :white_check_mark: 2 packages built:

- bk_rom_compressor
- rarezip

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- bk_rom_compressor
- rarezip

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- bk_rom_compressor
- rarezip

---

Error logs: `x86_64-darwin`

rarezip
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/n5m26l41458xj939291gv8fd1qnfg3vv-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
cd gzip &amp;&amp; make librarezip.a
make[1]: Entering directory &#x27;/nix/build/nix-11601-3742046708/source/gzip&#x27;
gcc -c -DSTDC_HEADERS=1 -DHAVE_UNISTD_H=1 -DDIRENT=1 -O -DAS_LIBRARY -fPIC gzip.c
/bin/sh: gcc: command not found
make[1]: *** [Makefile:168: gzip.o] Error 127
make[1]: Leaving directory &#x27;/nix/build/nix-11601-3742046708/source/gzip&#x27;
make: *** [Makefile:20: gzip/librarezip.a] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- bk_rom_compressor
- rarezip

---

Error logs: `aarch64-darwin`

rarezip
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/n5m26l41458xj939291gv8fd1qnfg3vv-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
cd gzip &amp;&amp; make librarezip.a
make[1]: Entering directory &#x27;/nix/build/nix-5239-3201000452/source/gzip&#x27;
gcc -c -DSTDC_HEADERS=1 -DHAVE_UNISTD_H=1 -DDIRENT=1 -O -DAS_LIBRARY -fPIC gzip.c
/bin/sh: gcc: command not found
make[1]: *** [Makefile:168: gzip.o] Error 127
make[1]: Leaving directory &#x27;/nix/build/nix-5239-3201000452/source/gzip&#x27;
make: *** [Makefile:20: gzip/librarezip.a] Error 2</pre>

Reviewed-by: keenanweaver <keenanweaver@users.noreply.github.com>
