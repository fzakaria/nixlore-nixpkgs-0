From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgit: init at 1.1.3
Date: Sat, 09 May 2026 16:06:17 +0000
Message-ID: <518355.c4412948722@nixpkgs.nixlore.dev>
In-Reply-To: <518355@nixpkgs.nixlore.dev>
References: <518355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518355#issuecomment-4412948722
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 518355`
Commit: `e0f87cab3c9765b4d5ee78c080215e2444188a3d`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pkgit

  :white_check_mark: 1 package built:

- tests.config-nix-unit

---

Error logs: `x86_64-linux`

pkgit
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/564anw7rhmgvkdjswqxi7jiz1yv78z9v-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
generating config.nims
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
/build/nim_builder.nim(176) nim_builder
/build/nim_builder.nim(119) buildPhase
/build/nim_builder.nim(72) getOutputDir
/nix/store/1g79vq82nyl5x79mmf36v8mf5ywxwi81-nim-unwrapped-2.2.4/nim/lib/std/assertions.nim(41) failedAssertImpl
/nix/store/1g79vq82nyl5x79mmf36v8mf5ywxwi81-nim-unwrapped-2.2.4/nim/lib/std/assertions.nim(36) raiseAssert
/nix/store/1g79vq82nyl5x79mmf36v8mf5ywxwi81-nim-unwrapped-2.2.4/nim/lib/system/fatal.nim(53) sysFatal
Error: unhandled exception: /build/nim_builder.nim(72, 11) `outputs.len &gt; 0`  [AssertionDefect]</pre>
