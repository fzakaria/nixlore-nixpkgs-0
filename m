From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] raxml: Add Darwin and introduce AVX and AVX2 builds
Date: Wed, 01 Apr 2026 12:01:17 +0000
Message-ID: <504364.c4169588983@nixpkgs.nixlore.dev>
In-Reply-To: <504364@nixpkgs.nixlore.dev>
References: <504364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504364#issuecomment-4169588983
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504364`
Commit: [`445ba6c6c02c3baf640afc6d44f65b76006c9b0e`](https://github.com/NixOS/nixpkgs/commit/445ba6c6c02c3baf640afc6d44f65b76006c9b0e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/445ba6c6c02c3baf640afc6d44f65b76006c9b0e..pull/504364/head))
Merge: [`491353d4395520ecdf924ef0c3c242f4e289c0cd`](https://github.com/NixOS/nixpkgs/commit/491353d4395520ecdf924ef0c3c242f4e289c0cd)

Logs: https://github.com/Eveeifyeve/nixpkgs-review-gha/actions/runs/23847321814

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- phylophlan
- phylophlan.dist
- raxml
- raxml-mpi

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- raxml-mpi

  :white_check_mark: 1 package built:

- raxml

---

Error logs: `x86_64-darwin`

raxml-mpi
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/lwbvkaigkm0hv6z93d0iqvw3n1336066-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
make: Makefile.SSE3.MPI.mac: No such file or directory
make: *** No rule to make target &#x27;Makefile.SSE3.MPI.mac&#x27;.  Stop.</pre>

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
