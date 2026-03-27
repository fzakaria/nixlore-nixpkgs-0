From: "FelixLusseau" <FelixLusseau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] dcv: 0.3.1 -> 0.3.2
Date: Fri, 27 Mar 2026 18:02:37 +0000
Message-ID: <503880.c4144328869@nixpkgs.nixlore.dev>
In-Reply-To: <503880@nixpkgs.nixlore.dev>
References: <503880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503880#issuecomment-4144328869
X-GitHub-Login: FelixLusseau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503880`
Commit: [`b43e61de7df715f1475fed30d25449a96447c2c8`](https://github.com/NixOS/nixpkgs/commit/b43e61de7df715f1475fed30d25449a96447c2c8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b43e61de7df715f1475fed30d25449a96447c2c8..pull/503880/head))
Merge: [`9bb5834977919d3723440aeee0841fe40c0d0e1b`](https://github.com/NixOS/nixpkgs/commit/9bb5834977919d3723440aeee0841fe40c0d0e1b)

Logs: https://github.com/FelixLusseau/nixpkgs-review-gha/actions/runs/23660051752

---
### `x86_64-linux`

  :x: 1 package failed to build:

- dcv

---

Error logs: `x86_64-linux`

dcv
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/yn9a13snlnbpgw4ymdlbrkskik0mv20d-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
  Building for linux/amd64 (x86_64)...
go: go.mod requires go &gt;= 1.26.0 (running go 1.25.7; GOTOOLCHAIN=local)
make: *** [Makefile:60: internal/docker/static-binaries/dcv-helper-amd64] Error 1</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- dcv

---

Error logs: `aarch64-linux`

dcv
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/yn9a13snlnbpgw4ymdlbrkskik0mv20d-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
  Building for linux/amd64 (x86_64)...
go: go.mod requires go &gt;= 1.26.0 (running go 1.25.7; GOTOOLCHAIN=local)
make: *** [Makefile:60: internal/docker/static-binaries/dcv-helper-amd64] Error 1</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- dcv

---

Error logs: `x86_64-darwin`

dcv
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/yn9a13snlnbpgw4ymdlbrkskik0mv20d-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
  Building for linux/amd64 (x86_64)...
go: go.mod requires go &gt;= 1.26.0 (running go 1.25.7; GOTOOLCHAIN=local)
make: *** [Makefile:60: internal/docker/static-binaries/dcv-helper-amd64] Error 1</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- dcv

---

Error logs: `aarch64-darwin`

dcv
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/yn9a13snlnbpgw4ymdlbrkskik0mv20d-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
  Building for linux/amd64 (x86_64)...
go: go.mod requires go &gt;= 1.26.0 (running go 1.25.7; GOTOOLCHAIN=local)
make: *** [Makefile:60: internal/docker/static-binaries/dcv-helper-amd64] Error 1</pre>
