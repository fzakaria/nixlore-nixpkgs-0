From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildFishPlugin: allow `finalAttrs` pattern
Date: Tue, 30 Jun 2026 19:23:30 +0000
Message-ID: <536604.c4847179353@nixpkgs.nixlore.dev>
In-Reply-To: <536604@nixpkgs.nixlore.dev>
References: <536604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536604#issuecomment-4847179353
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 536604`
Commit: `9897606c94c79e89a74007e97e0671dfb31fd02a`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- fishPlugins.tide

  :white_check_mark: 41 packages built:

- fishPlugins.ai
- fishPlugins.autopair
- fishPlugins.aws
- fishPlugins.bang-bang
- fishPlugins.async-prompt
- fishPlugins.bobthefish
- fishPlugins.bobthefisher
- fishPlugins.clownfish
- fishPlugins.colored-man-pages
- fishPlugins.exercism-cli-fish-wrapper
- fishPlugins.fifc
- fishPlugins.fish-bd
- fishPlugins.fish-you-should-use
- fishPlugins.fishbang
- fishPlugins.bass
- fishPlugins.fishtape_3
- fishPlugins.foreign-env
- fishPlugins.forgit
- fishPlugins.fzf
- fishPlugins.fzf-fish
- fishPlugins.git-abbr
- fishPlugins.github-copilot-cli-fish
- fishPlugins.grc
- fishPlugins.gruvbox
- fishPlugins.humantime-fish
- fishPlugins.hydro
- fishPlugins.macos
- fishPlugins.nvm
- fishPlugins.pisces
- fishPlugins.plugin-git
- fishPlugins.plugin-sudope
- fishPlugins.puffer
- fishPlugins.done
- fishPlugins.sdkman-for-fish
- fishPlugins.spark
- fishPlugins.sponge
- fishPlugins.transient-fish
- fishPlugins.wakatime-fish
- fishPlugins.z
- fishPlugins.pure
- fishPlugins.fishtape

---
### `aarch64-linux`

  :x: 1 package failed to build:

- fishPlugins.tide

  :white_check_mark: 41 packages built:

- fishPlugins.ai
- fishPlugins.async-prompt
- fishPlugins.autopair
- fishPlugins.aws
- fishPlugins.bang-bang
- fishPlugins.bobthefish
- fishPlugins.bobthefisher
- fishPlugins.clownfish
- fishPlugins.colored-man-pages
- fishPlugins.bass
- fishPlugins.done
- fishPlugins.fifc
- fishPlugins.fish-bd
- fishPlugins.fish-you-should-use
- fishPlugins.fishbang
- fishPlugins.fishtape
- fishPlugins.fishtape_3
- fishPlugins.foreign-env
- fishPlugins.forgit
- fishPlugins.fzf
- fishPlugins.exercism-cli-fish-wrapper
- fishPlugins.git-abbr
- fishPlugins.github-copilot-cli-fish
- fishPlugins.grc
- fishPlugins.gruvbox
- fishPlugins.fzf-fish
- fishPlugins.hydro
- fishPlugins.macos
- fishPlugins.nvm
- fishPlugins.pisces
- fishPlugins.plugin-git
- fishPlugins.plugin-sudope
- fishPlugins.puffer
- fishPlugins.pure
- fishPlugins.sdkman-for-fish
- fishPlugins.spark
- fishPlugins.sponge
- fishPlugins.transient-fish
- fishPlugins.wakatime-fish
- fishPlugins.z
- fishPlugins.humantime-fish

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- fishPlugins.tide

  :white_check_mark: 40 packages built:

- fishPlugins.ai
- fishPlugins.async-prompt
- fishPlugins.autopair
- fishPlugins.aws
- fishPlugins.bang-bang
- fishPlugins.bass
- fishPlugins.bobthefisher
- fishPlugins.clownfish
- fishPlugins.colored-man-pages
- fishPlugins.done
- fishPlugins.exercism-cli-fish-wrapper
- fishPlugins.fifc
- fishPlugins.fish-bd
- fishPlugins.fish-you-should-use
- fishPlugins.fishbang
- fishPlugins.fishtape
- fishPlugins.fishtape_3
- fishPlugins.foreign-env
- fishPlugins.forgit
- fishPlugins.fzf
- fishPlugins.git-abbr
- fishPlugins.github-copilot-cli-fish
- fishPlugins.grc
- fishPlugins.gruvbox
- fishPlugins.humantime-fish
- fishPlugins.hydro
- fishPlugins.macos
- fishPlugins.nvm
- fishPlugins.pisces
- fishPlugins.plugin-git
- fishPlugins.plugin-sudope
- fishPlugins.puffer
- fishPlugins.pure
- fishPlugins.spark
- fishPlugins.sponge
- fishPlugins.transient-fish
- fishPlugins.wakatime-fish
- fishPlugins.z
- fishPlugins.bobthefish
- fishPlugins.sdkman-for-fish

---

fishPlugins.tide
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/jmm7yrnhnvl199635q42x4s6iw7j4p7s-source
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
build flags: SHELL=/nix/store/zh1ijdhb6gng1509b1zrilb6xlzx60j6-bash-5.3p9/bin/bash
/nix/store/zh1ijdhb6gng1509b1zrilb6xlzx60j6-bash-5.3p9/bin/bash: line 1: fish_indent: command not found
make: *** [Makefile:8: fmt] Error 127</pre>

---

fishPlugins.tide
<pre>https://cache.nixos.org/vzm18yhn9par0nxbwjh40y95j3hzdi5l.narinfo
https://nix-community.cachix.org/vzm18yhn9par0nxbwjh40y95j3hzdi5l.narinfo
https://temp-cache.nix-community.org/vzm18yhn9par0nxbwjh40y95j3hzdi5l.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/jmm7yrnhnvl199635q42x4s6iw7j4p7s-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
no configure script, doing nothing
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
build flags: SHELL=/nix/store/vdi1l5bd0cl7x0aj10j1wvw53yy3jy2d-bash-5.3p9/bin/bash
/nix/store/vdi1l5bd0cl7x0aj10j1wvw53yy3jy2d-bash-5.3p9/bin/bash: line 1: fish_indent: command not found
make: *** [Makefile:8: fmt] Error 127</pre>

---

fishPlugins.tide
<pre>Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/jmm7yrnhnvl199635q42x4s6iw7j4p7s-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
no configure script, doing nothing
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
build flags: SHELL=/nix/store/azk9ni0ks4gbvy7msvaz7j7h32zllpja-bash-5.3p9/bin/bash
/nix/store/azk9ni0ks4gbvy7msvaz7j7h32zllpja-bash-5.3p9/bin/bash: line 1: fish_indent: command not found
make: *** [Makefile:8: fmt] Error 127</pre>
