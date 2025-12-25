From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: update on 2025-12-24
Date: Thu, 25 Dec 2025 13:40:46 +0000
Message-ID: <473898.c3691453984@nixpkgs.nixlore.dev>
In-Reply-To: <473898@nixpkgs.nixlore.dev>
References: <473898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473898#issuecomment-3691453984
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 473898 --package vimPlugins.cmp-copilot --package vimPlugins.copilot-vim`
Commit: `50e5f15562eddab71de3de8b6b5fd6e8d269534e`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- vimPlugins.cmp-copilot
- vimPlugins.copilot-vim

---

Error logs: `x86_64-linux`

vimPlugins.copilot-vim
<pre>Sourcing neovim-require-check-hook.sh
Using neovimRequireCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/4nl8cdzp89868h7wiskq9y7yn8ibbb87-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
no Makefile or custom checkPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
substituteStream() in derivation vimplugin-copilot.vim-1.58.0-unstable-2025-12-24: ERROR: pattern \ \ let\ node\ =\ get\(g:\,\ \&#x27;copilot_node_command\&#x27;\,\ \&#x27;\&#x27;\) doesn&#x27;t match anything in file &#x27;/nix/store/cfvmwxx43ciiq8gfx9bzdv0vhik521gk-vimplugin-copilot.vim-1.58.0-unstable-2025-12-24/autoload/copilot/client.vim&#x27;</pre>
