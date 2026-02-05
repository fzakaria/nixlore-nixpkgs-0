From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jujutsu: 0.37.0 -> 0.38.0
Date: Thu, 05 Feb 2026 15:18:07 +0000
Message-ID: <487261.c3854334806@nixpkgs.nixlore.dev>
In-Reply-To: <487261@nixpkgs.nixlore.dev>
References: <487261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487261#issuecomment-3854334806
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 487261`
Commit: `80d2eb6b739def1b8a86d58fdae14bb26d0db0fe`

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
jj-fzf: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/x12lw455sq6qy2wcya85d7rb88ybc3df-bash-interactive-5.3p9/bin/bash&quot;
preflight.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/x12lw455sq6qy2wcya85d7rb88ybc3df-bash-interactive-5.3p9/bin/bash&quot;
sfx.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/x12lw455sq6qy2wcya85d7rb88ybc3df-bash-interactive-5.3p9/bin/bash&quot;
version.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/x12lw455sq6qy2wcya85d7rb88ybc3df-bash-interactive-5.3p9/bin/bash&quot;
contrib/jj-am.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/x12lw455sq6qy2wcya85d7rb88ybc3df-bash-interactive-5.3p9/bin/bash&quot;
contrib/jj-foreach.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/x12lw455sq6qy2wcya85d7rb88ybc3df-bash-interactive-5.3p9/bin/bash&quot;
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install flags: SHELL=/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/bash PREFIX=/nix/store/bgdxa0l6y042lv2l0mib93kxxj5iskhy-jj-fzf-0.34.0 install
  GEN      check-deps
  OK         All preflight.sh checks passed
  GEN      doc/jj-fzf.1
doc/jj-fzf+cmds.1.md-301-  |
doc/jj-fzf+cmds.1.md-302-  = Function `format_short_change_id_with_hidden_and_divergent_info` doesn&#x27;t exist
doc/jj-fzf+cmds.1.md-303-Hint: Did you mean `format_short_change_id`, `format_short_change_id_with_change_offset`, `format_short_commit_header`, `format_short_commit_header_redacted`, `format_short_commit_id`, `format_short_id`, `format_short_signature`, `format_short_signature_oneline`?
doc/jj-fzf+cmds.1.md:304:__CMDRR_ERROR__=1
make: *** [Makefile.mk:45: doc/jj-fzf.1] Error 1</pre>
