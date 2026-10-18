From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] documentation-highlighter: move to pkgs/by-name, move source to separate directory && update
Date: Sun, 18 Oct 2026 12:48:06 +0000
Message-ID: <482507.c6250100265@nixpkgs.nixlore.dev>
In-Reply-To: <482507@nixpkgs.nixlore.dev>
References: <482507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482507#issuecomment-6250100265
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 482507`
Commit: `0e73041a712f2a6a14918cec70b69cabe1e17d32`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tests.config-nix-unit

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- nixpkgs-manual

  :white_check_mark: 1 package built:

- documentation-highlighter

---

Error logs: `x86_64-linux`

nixpkgs-manual
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/lvg4y7kpzybhs55dmcbzihq8m5msp6va-source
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
cp: cannot stat &#x27;/nix/store/4npna3lncadk2r6a59bsixqw8nfw95rw-documentation-highlighter/highlight.pack.js&#x27;: No such file or directory
cp: cannot stat &#x27;/nix/store/4npna3lncadk2r6a59bsixqw8nfw95rw-documentation-highlighter/LICENSE&#x27;: No such file or directory
cp: cannot stat &#x27;/nix/store/4npna3lncadk2r6a59bsixqw8nfw95rw-documentation-highlighter/mono-blue.css&#x27;: No such file or directory
cp: cannot stat &#x27;/nix/store/4npna3lncadk2r6a59bsixqw8nfw95rw-documentation-highlighter/loader.js&#x27;: No such file or directory</pre>
