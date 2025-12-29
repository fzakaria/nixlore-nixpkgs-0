From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orbiton: 2.70.0 -> 2.70.4
Date: Mon, 29 Dec 2025 17:53:54 +0000
Message-ID: <474629.c3697142650@nixpkgs.nixlore.dev>
In-Reply-To: <474629@nixpkgs.nixlore.dev>
References: <474629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474629#issuecomment-3697142650
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 474629`
Commit: [`625861e97f485447a3a16b6a32c77fc330af2871`](https://github.com/NixOS/nixpkgs/commit/625861e97f485447a3a16b6a32c77fc330af2871) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/625861e97f485447a3a16b6a32c77fc330af2871..pull/474629/head))
Merge: [`7c11960bf337268f04253e4878056f1c97279dcf`](https://github.com/NixOS/nixpkgs/commit/7c11960bf337268f04253e4878056f1c97279dcf)

Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/20579078034

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- orbiton

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- orbiton

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- orbiton

---

Error logs: `x86_64-darwin`

orbiton
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/k0m9lk7j5ixii3jnpaph4i2r52vdzxp3-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage .
buildPhase completed in 1 minutes 11 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
--- FAIL: TestPBcopy (0.00s)
FAIL

FAIL	github.com/xyproto/orbiton/v2	5.456s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- orbiton

---

Error logs: `aarch64-darwin`

orbiton
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/k0m9lk7j5ixii3jnpaph4i2r52vdzxp3-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Building subPackage .
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
--- FAIL: TestPBcopy (0.00s)
FAIL

FAIL	github.com/xyproto/orbiton/v2	1.900s
FAIL</pre>
