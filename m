From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix mentions for nodejs.python
Date: Tue, 31 Mar 2026 12:33:54 +0000
Message-ID: <505334.c4162319189@nixpkgs.nixlore.dev>
In-Reply-To: <505334@nixpkgs.nixlore.dev>
References: <505334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505334#issuecomment-4162319189
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 505334`
Commit: `201ccf894a7665098b49d031503ec7d1a79251ba`

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- rstudio
- rstudioWrapper

  :x: 1 package failed to build:

- smtp4dev

  :white_check_mark: 3 packages built:

- cherry-studio
- firefly-iii-data-importer
- koodo-reader

---

Error logs: `aarch64-darwin`

smtp4dev
<pre>npm warn Unknown env config &quot;nodedir&quot;. This will stop working in the next major version of npm.
npm warn Unknown env config &quot;platform&quot;. This will stop working in the next major version of npm.
npm warn Unknown env config &quot;arch&quot;. This will stop working in the next major version of npm.
rebuilt dependencies successfully
npm notice
npm notice New minor version of npm available! 11.9.0 -&gt; 11.12.1
npm notice Changelog: https://github.com/npm/cli/releases/tag/v11.12.1
npm notice To update run: npm install -g npm@11.12.1
npm notice
patching script interpreter paths in node_modules
~/source
Finished npmConfigHook
Running phase: configureNuget
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configureNuget&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Executing dotnetConfigureHook
=========/nix/store/47cczyi2k96smhabh0pslly456hwq6bf-dotnet-hook/nix-support/setup-hook: line 29:  1715 Abort trap: 6              dotnet tool restore</pre>
