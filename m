From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.11] neovim{,-unwrapped}: 0.11.6 -> 0.11.7
Date: Tue, 31 Mar 2026 14:05:50 +0000
Message-ID: <505132.r4037678535@nixpkgs.nixlore.dev>
In-Reply-To: <505132@nixpkgs.nixlore.dev>
References: <505132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505132#pullrequestreview-4037678535
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

No regressions

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 505132`
Commit: `d39b0da718a197f6abe6800f84b0f3a510a5da74`

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- vimPlugins.one-nvim
- vimPlugins.vim-markdown-composer

  :x: 3 packages failed to build:

- lua51Packages.rocks-dev-nvim
- vimPlugins.ctags-lsp-nvim
- vimacs

  :white_check_mark: 2241 packages built:

---

Error logs: `aarch64-darwin`

lua51Packages.rocks-dev-nvim
<pre>structuredAttrs is enabled
Sourcing luarocks-check-hook.sh
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/c9d853k6wzwsf6rd1s4sgh18wq65m8ks-source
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
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }</pre>

Reviewed-by: PerchunPak <PerchunPak@users.noreply.github.com>
