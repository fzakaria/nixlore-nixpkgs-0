From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 4.3.1 -> 4.3.2
Date: Tue, 30 Dec 2025 20:37:59 +0000
Message-ID: <475369.c3700520739@nixpkgs.nixlore.dev>
In-Reply-To: <475369@nixpkgs.nixlore.dev>
References: <475369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475369#issuecomment-3700520739
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 475369`
Commit: `53c1a7905192f2760adb4aa2288a02489a5fc82f`

---
### `x86_64-linux`

  :white_check_mark: 30 packages built:

- bat-extras.batdiff
- bat-extras.batgrep
- bat-extras.batman
- bat-extras.batpipe
- bat-extras.batwatch
- bat-extras.core
- bat-extras.prettybat
- direnv
- fish
- fish-lsp
- fish.doc
- fishMinimal
- fishMinimal.doc
- fishPlugins.bass
- fishPlugins.done
- fishPlugins.fishtape
- fishPlugins.fishtape_3
- fishPlugins.fzf-fish
- fishPlugins.humantime-fish
- fishPlugins.pure
- fzf-git-sh
- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo
- mise
- oh-my-fish
- swaynotificationcenter
- tests.writers.bin.fish
- tests.writers.simple.fish

---
### `aarch64-linux`

  :white_check_mark: 30 packages built:

- bat-extras.batdiff
- bat-extras.batgrep
- bat-extras.batman
- bat-extras.batpipe
- bat-extras.batwatch
- bat-extras.core
- bat-extras.prettybat
- direnv
- fish
- fish-lsp
- fish.doc
- fishMinimal
- fishMinimal.doc
- fishPlugins.bass
- fishPlugins.done
- fishPlugins.fishtape
- fishPlugins.fishtape_3
- fishPlugins.fzf-fish
- fishPlugins.humantime-fish
- fishPlugins.pure
- fzf-git-sh
- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo
- mise
- oh-my-fish
- swaynotificationcenter
- tests.writers.bin.fish
- tests.writers.simple.fish

---
### `x86_64-darwin`

  :x: 3 packages failed to build:

- fishPlugins.bass
- fishPlugins.fishtape_3
- fishPlugins.pure

  :white_check_mark: 25 packages built:

- bat-extras.batdiff
- bat-extras.batgrep
- bat-extras.batman
- bat-extras.batpipe
- bat-extras.batwatch
- bat-extras.core
- bat-extras.prettybat
- direnv
- fish
- fish-lsp
- fish.doc
- fishMinimal
- fishMinimal.doc
- fishPlugins.done
- fishPlugins.fishtape
- fishPlugins.humantime-fish
- fzf-git-sh
- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo
- mise
- oh-my-fish
- tests.writers.bin.fish
- tests.writers.simple.fish

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- fishPlugins.bass
- fishPlugins.fishtape_3
- fishPlugins.pure

  :white_check_mark: 25 packages built:

- bat-extras.batdiff
- bat-extras.batgrep
- bat-extras.batman
- bat-extras.batpipe
- bat-extras.batwatch
- bat-extras.core
- bat-extras.prettybat
- direnv
- fish
- fish-lsp
- fish.doc
- fishMinimal
- fishMinimal.doc
- fishPlugins.done
- fishPlugins.fishtape
- fishPlugins.humantime-fish
- fzf-git-sh
- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo
- mise
- oh-my-fish
- tests.writers.bin.fish
- tests.writers.simple.fish

---

Error logs: `x86_64-darwin`

fishPlugins.bass
<pre>Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/rmx1z3940a5bjw35arfpz31x27ls77p2-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
Running phase: checkPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;checkPhase&quot;}
warning: unhandled Platform key FamilyDisplayName
error: tool &#x27;make&#x27; not found</pre>

fishPlugins.fishtape_3
<pre>in function &#x27;@test&#x27; with arguments &#x27;tap = \#\ pass\ 5&#x27;
	called on line 18 of file /nix/var/nix/builds/nix-94240-2117521001/source/tests/tap.fish
not ok 30 tap
  ---
    operator: =
    expected:
    actual: &#x27;# pass 5&#x27;
    at: /nix/var/nix/builds/nix-94240-2117521001/source/tests/tap.fish:18
  ...
not ok 31 tap
  ---
    operator: =
    expected: &#x27;# fail 1&#x27;
    actual: &#x27;&#x27;
    at: /nix/var/nix/builds/nix-94240-2117521001/source/tests/tap.fish:19
  ...

1..31
# pass 21
# fail 10</pre>

---

Error logs: `aarch64-darwin`

fishPlugins.bass
<pre>Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/rmx1z3940a5bjw35arfpz31x27ls77p2-source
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
warning: unhandled Platform key FamilyDisplayName
error: tool &#x27;make&#x27; not found</pre>

fishPlugins.fishtape_3
<pre>in function &#x27;@test&#x27; with arguments &#x27;tap = \#\ pass\ 5&#x27;
	called on line 18 of file /nix/var/nix/builds/nix-22935-1893503552/source/tests/tap.fish
not ok 30 tap
  ---
    operator: =
    expected:
    actual: &#x27;# pass 5&#x27;
    at: /nix/var/nix/builds/nix-22935-1893503552/source/tests/tap.fish:18
  ...
not ok 31 tap
  ---
    operator: =
    expected: &#x27;# fail 1&#x27;
    actual: &#x27;&#x27;
    at: /nix/var/nix/builds/nix-22935-1893503552/source/tests/tap.fish:19
  ...

1..31
# pass 21
# fail 10</pre>
