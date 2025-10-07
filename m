From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] loki-tool: init at 0-unstable-2016-06-27
Date: Tue, 07 Oct 2025 19:24:53 +0000
Message-ID: <449602.c3378402554@nixpkgs.nixlore.dev>
In-Reply-To: <449602@nixpkgs.nixlore.dev>
References: <449602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449602#issuecomment-3378402554
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 449602`
Commit: [`1c4e123ffd7d1bc2ab770e60901024bf908a006b`](https://github.com/NixOS/nixpkgs/commit/1c4e123ffd7d1bc2ab770e60901024bf908a006b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1c4e123ffd7d1bc2ab770e60901024bf908a006b..pull/449602/head))
Merge: [`7924906b155c49dbecdd14eaf98eca2b31b7231e`](https://github.com/NixOS/nixpkgs/commit/7924906b155c49dbecdd14eaf98eca2b31b7231e)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18323118987

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- loki-tool

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- loki-tool

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- loki-tool

---

Error logs: `x86_64-darwin`

loki-tool
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/igdygp0b4hzn4h36pjin2hi1hr2zqaa5-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
gcc -c -o loki_flash.o loki_flash.c -g -static -Wall
make: gcc: No such file or directory
make: *** [Makefile:17: loki_flash.o] Error 127</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- loki-tool

---

Error logs: `aarch64-darwin`

loki-tool
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/igdygp0b4hzn4h36pjin2hi1hr2zqaa5-source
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
gcc -c -o loki_flash.o loki_flash.c -g -static -Wall
make: gcc: No such file or directory
make: *** [Makefile:17: loki_flash.o] Error 127</pre>
