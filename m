From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jujutsu: 0.36.0 -> 0.37.0
Date: Thu, 08 Jan 2026 08:25:59 +0000
Message-ID: <477942.c3722761329@nixpkgs.nixlore.dev>
In-Reply-To: <477942@nixpkgs.nixlore.dev>
References: <477942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477942#issuecomment-3722761329
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 477942`
Commit: `1d2fc125aba63f979c207e1b34ac1898cfa20140`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- jj-fzf

  :white_check_mark: 3 packages built:

- ctags-lsp
- jujutsu
- lazyjj

---

Error logs: `x86_64-linux`

jj-fzf
<pre>patching script interpreter paths in jj-fzf preflight.sh sfx.sh version.sh contrib/jj-am.sh contrib/jj-foreach.sh
jj-fzf: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/hkbylipx1iiawqdcjv858p501wv81bpm-bash-interactive-5.3p3/bin/bash&quot;
preflight.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/hkbylipx1iiawqdcjv858p501wv81bpm-bash-interactive-5.3p3/bin/bash&quot;
sfx.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/hkbylipx1iiawqdcjv858p501wv81bpm-bash-interactive-5.3p3/bin/bash&quot;
version.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/hkbylipx1iiawqdcjv858p501wv81bpm-bash-interactive-5.3p3/bin/bash&quot;
contrib/jj-am.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/hkbylipx1iiawqdcjv858p501wv81bpm-bash-interactive-5.3p3/bin/bash&quot;
contrib/jj-foreach.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/hkbylipx1iiawqdcjv858p501wv81bpm-bash-interactive-5.3p3/bin/bash&quot;
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install flags: SHELL=/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash PREFIX=/nix/store/d0zsnkccimbz0g5f2dgqp9xbwbv9v2l9-jj-fzf-0.34.0 install
  GEN      check-deps
  OK         All preflight.sh checks passed
  GEN      doc/jj-fzf.1
doc/jj-fzf+cmds.1.md-301-  |
doc/jj-fzf+cmds.1.md-302-  = Function `format_short_change_id_with_hidden_and_divergent_info` doesn&#x27;t exist
doc/jj-fzf+cmds.1.md-303-Hint: Did you mean `format_short_change_id`, `format_short_change_id_with_change_offset`, `format_short_commit_header`, `format_short_commit_header_redacted`, `format_short_commit_id`, `format_short_id`, `format_short_signature`, `format_short_signature_oneline`?
doc/jj-fzf+cmds.1.md:304:__CMDRR_ERROR__=1
make: *** [Makefile.mk:45: doc/jj-fzf.1] Error 1</pre>
