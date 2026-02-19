From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.argostranslate: modernize, update, and enable tests
Date: Thu, 19 Feb 2026 19:05:42 +0000
Message-ID: <491472.c3929329489@nixpkgs.nixlore.dev>
In-Reply-To: <491472@nixpkgs.nixlore.dev>
References: <491472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491472#issuecomment-3929329489
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 491472`
Commit: `4ea2d3ad5150c2395dcf9fb154c949e9e8145d83`

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.argostranslate
- python313Packages.argostranslate.dist
- python313Packages.translatehtml
- python313Packages.translatehtml.dist

---

Error logs: `aarch64-darwin`

python313Packages.argostranslate
<pre>checking for references to /nix/var/nix/b/1l76nqzz7py030agd67y37ampx/ in /nix/store/bqhwpdgpq609wz1dj83aj84gw1wfd665-python3.13-argostranslate-1.10.0-dist...
patching script interpreter paths in /nix/store/bqhwpdgpq609wz1dj83aj84gw1wfd665-python3.13-argostranslate-1.10.0-dist
Rewriting #!/nix/store/qzgxkh5rnlswnj5ywhag0djwvn83kr3r-python3-3.13.11/bin/python3.13 to #!/nix/store/qzgxkh5rnlswnj5ywhag0djwvn83kr3r-python3-3.13.11
wrapping `/nix/store/pz5dap8n3q6mym7vd9rwvam0ikvwf31v-python3.13-argostranslate-1.10.0/bin/argos-translate&#x27;...
Rewriting #!/nix/store/qzgxkh5rnlswnj5ywhag0djwvn83kr3r-python3-3.13.11/bin/python3.13 to #!/nix/store/qzgxkh5rnlswnj5ywhag0djwvn83kr3r-python3-3.13.11
wrapping `/nix/store/pz5dap8n3q6mym7vd9rwvam0ikvwf31v-python3.13-argostranslate-1.10.0/bin/argospm&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: argostranslate argostranslate.translate
/nix/store/qzgxkh5rnlswnj5ywhag0djwvn83kr3r-python3-3.13.11/bin/python3.13: No module named pip</pre>
