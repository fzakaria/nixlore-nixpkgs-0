From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.vim-matchup: run tests
Date: Mon, 08 Jun 2026 15:37:59 +0000
Message-ID: <529543.c4650671149@nixpkgs.nixlore.dev>
In-Reply-To: <529543@nixpkgs.nixlore.dev>
References: <529543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529543#issuecomment-4650671149
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 529543 --package vimPlugins.vim-matchup`
Commit: `433a1d63b3cc3314cf36e56304f7a6b6ea97cdb6`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- vimPlugins.vim-matchup

---
### `aarch64-linux`

  :x: 1 package failed to build:

- vimPlugins.vim-matchup

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- vimPlugins.vim-matchup

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- vimPlugins.vim-matchup

---

vimPlugins.vim-matchup
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
make: Entering directory &#x27;/build/source/test/new/test-core&#x27;
make: Leaving directory &#x27;/build/source/test/new/test-core&#x27;
make: Entering directory &#x27;/build/source/test/new/test-delim&#x27;
make: Leaving directory &#x27;/build/source/test/new/test-delim&#x27;
make: Entering directory &#x27;/build/source/test/new/test-loader&#x27;
make: Leaving directory &#x27;/build/source/test/new/test-loader&#x27;
make: Entering directory &#x27;/build/source/test/new/test-syn&#x27;
MODE=0 nvim --headless -u test.vim
MODE=1 nvim --headless -u test.vim
test.vim:28: Expected 2 but got 1
make: *** [Makefile:10: test] Error 1
make: Leaving directory &#x27;/build/source/test/new/test-syn&#x27;</pre>

---

vimPlugins.vim-matchup
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
Running phase: checkPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;checkPhase&quot;}
make: Entering directory &#x27;/build/source/test/new/test-core&#x27;
make: Leaving directory &#x27;/build/source/test/new/test-core&#x27;
make: Entering directory &#x27;/build/source/test/new/test-delim&#x27;
make: Leaving directory &#x27;/build/source/test/new/test-delim&#x27;
make: Entering directory &#x27;/build/source/test/new/test-loader&#x27;
make: Leaving directory &#x27;/build/source/test/new/test-loader&#x27;
make: Entering directory &#x27;/build/source/test/new/test-syn&#x27;
MODE=0 nvim --headless -u test.vim
MODE=1 nvim --headless -u test.vim
test.vim:28: Expected 2 but got 1
make: *** [Makefile:10: test] Error 1
make: Leaving directory &#x27;/build/source/test/new/test-syn&#x27;</pre>

---

vimPlugins.vim-matchup
<pre>https://nix-community.cachix.org/8ba3rlqdb2xsbpg7jpw6ksn66s6nyirp.narinfo
https://temp-cache.nix-community.org/8ba3rlqdb2xsbpg7jpw6ksn66s6nyirp.narinfo
structuredAttrs is enabled
Sourcing vim-gen-doc-hook
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/wjwi3fxq5bd14i6snpx5m7y360vza8vp-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
Running phase: checkPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;checkPhase&quot;}
make: Entering directory &#x27;/nix/var/nix/builds/nix-50273-3819556263/source/test/new/test-core&#x27;
test_perf.vim:15: Expected True but got 0
make: *** [Makefile:10: test] Error 1
make: Leaving directory &#x27;/nix/var/nix/builds/nix-50273-3819556263/source/test/new/test-core&#x27;</pre>

---

vimPlugins.vim-matchup
<pre>structuredAttrs is enabled
Sourcing vim-gen-doc-hook
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/wjwi3fxq5bd14i6snpx5m7y360vza8vp-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
Running phase: checkPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;checkPhase&quot;}
make: Entering directory &#x27;/nix/var/nix/builds/nix-50264-285600607/source/test/new/test-core&#x27;
test_perf.vim:15: Expected True but got 0
make: *** [Makefile:10: test] Error 1
make: Leaving directory &#x27;/nix/var/nix/builds/nix-50264-285600607/source/test/new/test-core&#x27;</pre>
