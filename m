From: "straight-shoota" <straight-shoota@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal_1_19: init at 1.19.1
Date: Wed, 28 Jan 2026 23:42:20 +0000
Message-ID: <484749.c3814515817@nixpkgs.nixlore.dev>
In-Reply-To: <484749@nixpkgs.nixlore.dev>
References: <484749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484749#issuecomment-3814515817
X-GitHub-Login: straight-shoota
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 484749`
Commit: `f1595bd392f0a5751a2e05d2db5b5f502809e7d6`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- crystalline

  :white_check_mark: 22 packages built:

- ahk_x11
- ameba
- ameba-ls
- amqpcat
- blahaj
- collision
- coverage-reporter
- crystal (crystal_1_19)
- crystal.bin (crystal_1_19.bin)
- crystal.lib (crystal_1_19.lib)
- crystal2nix
- gi-crystal
- icr
- invidious
- kakoune-cr
- lucky-cli
- mint
- oq
- rtfm
- shards
- thicket
- tmuxPlugins.fingers

---

Error logs: `x86_64-linux`

crystalline
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Error: Could not find location of llvm-config. Please specify path in environment variable LLVM_CONFIG.
Supported LLVM versions: 22 21.1 20.1 19.1 18.1 17 16 15 14 13 12 11.1 11 10 9 8
Showing last frame. Use --error-trace for full trace.

In /nix/store/p89xdka5r7b6qxynxlcqxwfyr9xsf9s0-crystal-1.19.1-lib/crystal/llvm/lib_llvm.cr:20:44

 20 | {% llvm_config = env(&quot;LLVM_CONFIG&quot;) || `sh #{__DIR__}/ext/find-llvm-config.sh`.stringify %}
                                             ^
Error: error executing command: sh /nix/store/p89xdka5r7b6qxynxlcqxwfyr9xsf9s0-crystal-1.19.1-lib/crystal/llvm/ext/find-llvm-config.sh, got exit status 1
[1/14] Parse
[1/14] Parse
[2/14] Semantic (top level)              </pre>
