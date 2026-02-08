From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ioping: split man output
Date: Sun, 08 Feb 2026 17:21:40 +0000
Message-ID: <488371.c3867668810@nixpkgs.nixlore.dev>
In-Reply-To: <488371@nixpkgs.nixlore.dev>
References: <488371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488371#issuecomment-3867668810
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 488371`
Commit: [`a292268556ef92f768621addb32c595debfcc372`](https://github.com/NixOS/nixpkgs/commit/a292268556ef92f768621addb32c595debfcc372) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a292268556ef92f768621addb32c595debfcc372..pull/488371/head))
Merge: [`2bf6eb49cb2f7f4e9d230930f06faaba8dc2c671`](https://github.com/NixOS/nixpkgs/commit/2bf6eb49cb2f7f4e9d230930f06faaba8dc2c671)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/21802030060

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ioping
- ioping.man

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- ioping
- ioping.man

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- ioping
- ioping.man

---

Error logs: `x86_64-darwin`

ioping
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/787vs5bsd9j8cqghmnz4dh85v14di419-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/6sqvkdyg4hx74sm0z6xna3r7swqclrk8-bash-5.3p9/bin/bash PREFIX=\$\(out\)
/nix/store/6sqvkdyg4hx74sm0z6xna3r7swqclrk8-bash-5.3p9/bin/bash: line 1: gcc: command not found
/nix/store/6sqvkdyg4hx74sm0z6xna3r7swqclrk8-bash-5.3p9/bin/bash: line 1: gcc: command not found
gcc -o ioping ioping.c -DEXTRA_VERSION=\&quot;\&quot; -g -O2 -funroll-loops -ftree-vectorize -std=gnu99 -Wall -Wextra -pedantic  -lm -lrt
/nix/store/6sqvkdyg4hx74sm0z6xna3r7swqclrk8-bash-5.3p9/bin/bash: line 1: gcc: command not found
make: *** [Makefile:96: ioping] Error 127</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- ioping
- ioping.man

---

Error logs: `aarch64-darwin`

ioping
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/787vs5bsd9j8cqghmnz4dh85v14di419-source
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
build flags: SHELL=/nix/store/vlfjhc9730i65q1xhzf51kzh58s9kxnp-bash-5.3p9/bin/bash PREFIX=\$\(out\)
/nix/store/vlfjhc9730i65q1xhzf51kzh58s9kxnp-bash-5.3p9/bin/bash: line 1: gcc: command not found
/nix/store/vlfjhc9730i65q1xhzf51kzh58s9kxnp-bash-5.3p9/bin/bash: line 1: gcc: command not found
gcc -o ioping ioping.c -DEXTRA_VERSION=\&quot;\&quot; -g -O2 -funroll-loops -ftree-vectorize -std=gnu99 -Wall -Wextra -pedantic  -lm -lrt
/nix/store/vlfjhc9730i65q1xhzf51kzh58s9kxnp-bash-5.3p9/bin/bash: line 1: gcc: command not found
make: *** [Makefile:96: ioping] Error 127</pre>
