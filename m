From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunspell-colorize: init at 0-unstable-2026-01-19
Date: Wed, 25 Mar 2026 03:19:12 +0000
Message-ID: <503237.c4122851153@nixpkgs.nixlore.dev>
In-Reply-To: <503237@nixpkgs.nixlore.dev>
References: <503237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503237#issuecomment-4122851153
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503237`
Commit: [`f6179863542c79d357293def614f0b7710bb2fac`](https://github.com/NixOS/nixpkgs/commit/f6179863542c79d357293def614f0b7710bb2fac) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f6179863542c79d357293def614f0b7710bb2fac..pull/503237/head))
Merge: [`c0bd4357efb097d955e5e0646bbde705a50358fb`](https://github.com/NixOS/nixpkgs/commit/c0bd4357efb097d955e5e0646bbde705a50358fb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23523123674

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503237-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i1i2wfla7jixn9mz02rp3xx3wjwiwmr5-hunspell-colorize-0-unstable-2026-01-19
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503237-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rb31bl3m3g8606c95a0i407dxi8ils80-hunspell-colorize-0-unstable-2026-01-19
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hunspell-colorize

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hunspell-colorize

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- hunspell-colorize

---

Error logs: `x86_64-darwin`

hunspell-colorize
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/ppqa524nmpc0gzkay1vhcki9dpgj14vx-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/66x1d7x3x043rkcrrrd5602aay0g6xsn-bash-5.3p9/bin/bash
gcc -O2 -Wall -I/nix/store/0vslwwz2b73hw996s0a9lmz4072cm7r9-hunspell-1.7.2-dev/include/hunspell   -c -o huncolor.o huncolor.c
/nix/store/66x1d7x3x043rkcrrrd5602aay0g6xsn-bash-5.3p9/bin/bash: line 1: gcc: command not found
make: *** [&lt;builtin&gt;: huncolor.o] Error 127</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- hunspell-colorize

---

Error logs: `aarch64-darwin`

hunspell-colorize
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/ppqa524nmpc0gzkay1vhcki9dpgj14vx-source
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
build flags: SHELL=/nix/store/s0psayl7zvkvwdcqc8fy1sbv8rlf1yq8-bash-5.3p9/bin/bash
gcc -O2 -Wall -I/nix/store/6z109gdb0ys3vvan3fyadq7ljyc5qkvz-hunspell-1.7.2-dev/include/hunspell   -c -o huncolor.o huncolor.c
/nix/store/s0psayl7zvkvwdcqc8fy1sbv8rlf1yq8-bash-5.3p9/bin/bash: line 1: gcc: command not found
make: *** [&lt;builtin&gt;: huncolor.o] Error 127</pre>
