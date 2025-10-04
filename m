From: "puiyq" <puiyq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dctrl-tools: init 2.24-2
Date: Sat, 04 Oct 2025 17:58:32 +0000
Message-ID: <448359.c3368447523@nixpkgs.nixlore.dev>
In-Reply-To: <448359@nixpkgs.nixlore.dev>
References: <448359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448359#issuecomment-3368447523
X-GitHub-Login: puiyq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448359`
Commit: [`d02ce91a58f4b24346767f8c998138ed6c1ee369`](https://github.com/NixOS/nixpkgs/commit/d02ce91a58f4b24346767f8c998138ed6c1ee369) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d02ce91a58f4b24346767f8c998138ed6c1ee369..pull/448359/head))
Merge: [`72c6dfb3dcf9201b0581d646534baba9d49bfec7`](https://github.com/NixOS/nixpkgs/commit/72c6dfb3dcf9201b0581d646534baba9d49bfec7)

Logs: https://github.com/yapxuan/nixpkgs-review-gha/actions/runs/18247556730

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dctrl-tools

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dctrl-tools

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- dctrl-tools

---

Error logs: `x86_64-darwin`

dctrl-tools
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/n7lw69r979px54g0hjkf8xrc4s9kkrry-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/8sr7hb39in8j6150vfw4jgrfzmw0g7nh-bash-5.3p3/bin/bash
sed &#x27;s*VERSION*2.24*&#x27; sync-available/sync-available.cp &gt; sync-available/sync-available
chmod 755 sync-available/sync-available
sed &#x27;s*SYSCONF*/nix/store/avd1gnlk43hnyyr1ikcggk4g3cqvnsqr-dctrl-tools-2.24-2/etc*&#x27; man/grep-dctrl.1.cp &gt; man/grep-dctrl.1
gcc   -g -O2 -Wall -Wextra -std=gnu99 -Ilib -DENABLE_L_DEBUG -D_GNU_SOURCE -DSYSCONF=\&quot;/nix/store/avd1gnlk43hnyyr1ikcggk4g3cqvnsqr-dctrl-tools-2.24-2/etc\&quot; -DHAVE_GETTEXT -DPACKAGE=\&quot;dctrl-tools\&quot; -DLOCALEDIR=\&quot;/nix/store/avd1gnlk43hnyyr1ikcggk4g3cqvnsqr-dctrl-tools-2.24-2/share/locale\&quot;  -DVERSION=\&quot;2.24\&quot; -DMAINTAINER=&#x27;&quot;Antti-Juhani Kaijanaho &lt;antti-juhani@kaijanaho.fi&gt;&quot;&#x27; -MD -MF grep-dctrl/grep-dctrl.d -c -o grep-dctrl/grep-dctrl.o grep-dctrl/grep-dctrl.c
/nix/store/8sr7hb39in8j6150vfw4jgrfzmw0g7nh-bash-5.3p3/bin/bash: line 1: gcc: command not found
make: *** [GNUmakefile:136: grep-dctrl/grep-dctrl.o] Error 127</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- dctrl-tools

---

Error logs: `aarch64-darwin`

dctrl-tools
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/n7lw69r979px54g0hjkf8xrc4s9kkrry-source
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
build flags: SHELL=/nix/store/k385hp16fsc8llfacr3phmmwnlfymdrz-bash-5.3p3/bin/bash
sed &#x27;s*VERSION*2.24*&#x27; sync-available/sync-available.cp &gt; sync-available/sync-available
chmod 755 sync-available/sync-available
sed &#x27;s*SYSCONF*/nix/store/w8k5aymdhifrnds66vqjy7j0fi5ayk14-dctrl-tools-2.24-2/etc*&#x27; man/grep-dctrl.1.cp &gt; man/grep-dctrl.1
gcc   -g -O2 -Wall -Wextra -std=gnu99 -Ilib -DENABLE_L_DEBUG -D_GNU_SOURCE -DSYSCONF=\&quot;/nix/store/w8k5aymdhifrnds66vqjy7j0fi5ayk14-dctrl-tools-2.24-2/etc\&quot; -DHAVE_GETTEXT -DPACKAGE=\&quot;dctrl-tools\&quot; -DLOCALEDIR=\&quot;/nix/store/w8k5aymdhifrnds66vqjy7j0fi5ayk14-dctrl-tools-2.24-2/share/locale\&quot;  -DVERSION=\&quot;2.24\&quot; -DMAINTAINER=&#x27;&quot;Antti-Juhani Kaijanaho &lt;antti-juhani@kaijanaho.fi&gt;&quot;&#x27; -MD -MF grep-dctrl/grep-dctrl.d -c -o grep-dctrl/grep-dctrl.o grep-dctrl/grep-dctrl.c
/nix/store/k385hp16fsc8llfacr3phmmwnlfymdrz-bash-5.3p3/bin/bash: line 1: gcc: command not found
make: *** [GNUmakefile:136: grep-dctrl/grep-dctrl.o] Error 127</pre>
