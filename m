From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] consul: 1.21.4 -> 1.21.5
Date: Sun, 05 Oct 2025 03:54:07 +0000
Message-ID: <448728.c3368724809@nixpkgs.nixlore.dev>
In-Reply-To: <448728@nixpkgs.nixlore.dev>
References: <448728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448728#issuecomment-3368724809
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448728`
Commit: [`fe926efcecc64d3b7226fd14d035c4782282215b`](https://github.com/NixOS/nixpkgs/commit/fe926efcecc64d3b7226fd14d035c4782282215b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fe926efcecc64d3b7226fd14d035c4782282215b..pull/448728/head))
Merge: [`328976e7b1e3d4048525726314dff5c54d4ba612`](https://github.com/NixOS/nixpkgs/commit/328976e7b1e3d4048525726314dff5c54d4ba612)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/18253524686

---
### `x86_64-linux`

  :x: 1 package failed to build:

- consul

---

Error logs: `x86_64-linux`

consul
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/lz2jkg4c9j8fhksr45jy3pn65s9vpylv-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./.
go: go.mod requires go &gt;= 1.25.0 (running go 1.24.6; GOTOOLCHAIN=local)</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- consul

---

Error logs: `aarch64-linux`

consul
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/lz2jkg4c9j8fhksr45jy3pn65s9vpylv-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./.
go: go.mod requires go &gt;= 1.25.0 (running go 1.24.6; GOTOOLCHAIN=local)</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- consul

---

Error logs: `x86_64-darwin`

consul
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/lz2jkg4c9j8fhksr45jy3pn65s9vpylv-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./.
go: go.mod requires go &gt;= 1.25.0 (running go 1.24.6; GOTOOLCHAIN=local)</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- consul

---

Error logs: `aarch64-darwin`

consul
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/lz2jkg4c9j8fhksr45jy3pn65s9vpylv-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage ./.
go: go.mod requires go &gt;= 1.25.0 (running go 1.24.6; GOTOOLCHAIN=local)</pre>
