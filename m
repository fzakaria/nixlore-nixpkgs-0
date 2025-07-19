From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] models-dev: init at 0-unstable-2025-07-14
Date: Sat, 19 Jul 2025 16:09:36 +0000
Message-ID: <426698.c3092431525@nixpkgs.nixlore.dev>
In-Reply-To: <426698@nixpkgs.nixlore.dev>
References: <426698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426698#issuecomment-3092431525
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 426698 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/16390410537

---
### `x86_64-linux`

  :x: 1 package failed to build:

- models-dev

---

Error logs: `x86_64-linux`

models-dev
<pre>Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
patching script interpreter paths in packages/web/script/build.ts
packages/web/script/build.ts: interpreter directive changed from "#!/usr/bin/env bun" to "/nix/store/i3qa9zw9wvjnprfgflcwyv3rflkiw9j7-bun-1.2.13/bin/bun"
$ ./script/build.ts
ENOENT: no such file or directory, open './dist/index.html'
    path: "./dist/index.html",
 syscall: "open",
   errno: -2,
    code: "ENOENT"

Bun v1.2.13 (Linux x64)
error: script "build" exited with code 1</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- models-dev

---

Error logs: `aarch64-linux`

models-dev
<pre>Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
patching script interpreter paths in packages/web/script/build.ts
packages/web/script/build.ts: interpreter directive changed from "#!/usr/bin/env bun" to "/nix/store/6jbg0irk6k8j62g8di7jdcq6q3n7r6mf-bun-1.2.13/bin/bun"
$ ./script/build.ts
ENOENT: no such file or directory, open './dist/index.html'
    path: "./dist/index.html",
 syscall: "open",
   errno: -2,
    code: "ENOENT"

Bun v1.2.13 (Linux arm64)
error: script "build" exited with code 1</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- models-dev

---

Error logs: `x86_64-darwin`

models-dev
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/d3nc42xvgh3mqvs2d1wbj8h0xjnaxrgx-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
patching script interpreter paths in packages/web/script/build.ts
packages/web/script/build.ts: interpreter directive changed from "#!/usr/bin/env bun" to "/nix/store/2m8p9l4rf4f9wlfg08p1ml203wgjjcdz-bun-1.2.13/bin/bun"
/nix/store/xgddd6sbl880k2r2na0c3vzybhnbjv3n-stdenv-darwin/setup: line 1773: 20895 Illegal instruction: 4  bun run build</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- models-dev

---

Error logs: `aarch64-darwin`

models-dev
<pre>Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
patching script interpreter paths in packages/web/script/build.ts
packages/web/script/build.ts: interpreter directive changed from "#!/usr/bin/env bun" to "/nix/store/4wdqbx287z7kzx5f3g2y619g1m620qwy-bun-1.2.13/bin/bun"
$ ./script/build.ts
ENOENT: no such file or directory, open './dist/index.html'
    path: "./dist/index.html",
 syscall: "open",
   errno: -2,
    code: "ENOENT"

Bun v1.2.13 (macOS arm64)
error: script "build" exited with code 1</pre>
