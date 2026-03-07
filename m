From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.starlette-admin: unbreak by patching pyproject
Date: Sat, 07 Mar 2026 02:16:41 +0000
Message-ID: <497369.c4015271427@nixpkgs.nixlore.dev>
In-Reply-To: <497369@nixpkgs.nixlore.dev>
References: <497369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497369#issuecomment-4015271427
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 497369`
Commit: `9ae4263eded354c7fb70330578db1a346c0ec5c1`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python314Packages.reflex-chakra
- python314Packages.reflex-chakra.dist

  :white_check_mark: 8 packages built:

- python313Packages.reflex
- python313Packages.reflex.dist
- python313Packages.starlette-admin
- python313Packages.starlette-admin.dist
- python314Packages.reflex
- python314Packages.reflex.dist
- python314Packages.starlette-admin
- python314Packages.starlette-admin.dist

---

Error logs: `x86_64-linux`

python313Packages.reflex-chakra
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/7j6z06b4b2yb618wn87fw587c8zac72q-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/uv.lock&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

ERROR Missing dependencies:
	uv-dynamic-versioning</pre>
