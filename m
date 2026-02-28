From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages: update on 2026-02-28
Date: Sat, 28 Feb 2026 19:10:57 +0000
Message-ID: <495260.c3977602880@nixpkgs.nixlore.dev>
In-Reply-To: <495260@nixpkgs.nixlore.dev>
References: <495260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495260#issuecomment-3977602880
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 495260`
Commit: `e2d0423be0a53432e279e82b6b4177334df722ed`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- lua55Packages.rest-nvim
- lua55Packages.xml2lua
- mudlet

  :white_check_mark: 43 packages built:

- lua51Packages.fzf-lua
- lua51Packages.grug-far-nvim
- lua51Packages.haskell-tools-nvim
- lua51Packages.luautf8
- lua51Packages.moonscript
- lua51Packages.rustaceanvim
- luaPackages.fzf-lua (lua52Packages.fzf-lua)
- luaPackages.grug-far-nvim (lua52Packages.grug-far-nvim)
- luaPackages.haskell-tools-nvim (lua52Packages.haskell-tools-nvim)
- luaPackages.luautf8 (lua52Packages.luautf8)
- luaPackages.moonscript (lua52Packages.moonscript)
- lua53Packages.fzf-lua
- lua53Packages.grug-far-nvim
- lua53Packages.haskell-tools-nvim
- lua53Packages.luautf8
- lua53Packages.moonscript
- lua54Packages.fzf-lua
- lua54Packages.grug-far-nvim
- lua54Packages.haskell-tools-nvim
- lua54Packages.luautf8
- lua54Packages.moonscript
- lua55Packages.fzf-lua
- lua55Packages.grug-far-nvim
- lua55Packages.haskell-tools-nvim
- lua55Packages.luautf8
- luajitPackages.fzf-lua
- luajitPackages.grug-far-nvim
- luajitPackages.haskell-tools-nvim
- luajitPackages.luautf8
- luajitPackages.moonscript
- luajitPackages.rustaceanvim
- mpvScripts.mpv-webm
- openrussian-cli
- rusty-path-of-building
- sile
- sile.dev
- sile.doc
- sile.man
- vimPlugins.fzf-lua
- vimPlugins.grug-far-nvim
- vimPlugins.haskell-tools-nvim
- vimPlugins.rustaceanvim
- vimPlugins.vectorcode-nvim

---

Error logs: `x86_64-linux`

lua55Packages.xml2lua
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/g1i282zgxkdmi8haqmm36cb2n1irxk5h-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }

Missing dependencies for xml2lua 1.6-2:
   lua &gt;= 5.1, &lt;= 5.4 (not installed)

xml2lua 1.6-2 depends on lua &gt;= 5.1, &lt;= 5.4 (not installed)

Error: Could not satisfy dependency lua &gt;= 5.1, &lt;= 5.4: Rock lua 5.5-1 is already provided by VM or via &#x27;rocks_provided&#x27; in the config file.</pre>

mudlet
<pre>/build/source/3rdparty/edbee-lib/vendor/onig/regparse.c:561:1: note: &#x27;i_names&#x27; declared here
  561 | i_names(UChar* key ARG_UNUSED, NameEntry* e, INamesArg* arg)
      | ^~~~~~~
/build/source/3rdparty/edbee-lib/vendor/onig/regparse.c: In function &#x27;onig_renumber_name_table&#x27;:
/build/source/3rdparty/edbee-lib/vendor/onig/regparse.c:616:24: error: passing argument 2 of &#x27;onig_st_foreach&#x27; from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  616 |     onig_st_foreach(t, i_renumber_name, (HashDataType )map);
      |                        ^~~~~~~~~~~~~~~
      |                        |
      |                        int (*)(OnigUChar *, NameEntry *, GroupNumRemap *) {aka int (*)(unsigned char *, NameEntry *, GroupNumRemap *)}
/build/source/3rdparty/edbee-lib/vendor/onig/st.h:128:28: note: expected &#x27;int (*)(void)&#x27; but argument is of type &#x27;int (*)(OnigUChar *, NameEntry *, GroupNumRemap *)&#x27; {aka &#x27;int (*)(unsigned char *, NameEntry *, GroupNumRemap *)&#x27;}
  128 | int st_foreach(st_table *, int (*)(ANYARGS), st_data_t);
      |                            ^~~~~~~~~~~~~~~~
/build/source/3rdparty/edbee-lib/vendor/onig/regparse.c:594:1: note: &#x27;i_renumber_name&#x27; declared here
  594 | i_renumber_name(UChar* key ARG_UNUSED, NameEntry* e, GroupNumRemap* map)
      | ^~~~~~~~~~~~~~~
make[2]: *** [3rdparty/edbee-lib/edbee-lib/CMakeFiles/edbee-lib.dir/build.make:1269: 3rdparty/edbee-lib/edbee-lib/CMakeFiles/edbee-lib.dir/__/vendor/onig/regparse.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
[ 64%] Building C object 3rdparty/edbee-lib/edbee-lib/CMakeFiles/edbee-lib.dir/__/vendor/onig/regposix.c.o
make[1]: *** [CMakeFiles/Makefile2:452: 3rdparty/edbee-lib/edbee-lib/CMakeFiles/edbee-lib.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>
