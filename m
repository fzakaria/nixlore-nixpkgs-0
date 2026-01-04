From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.securesystemslib: build w/ current hatchling
Date: Sun, 04 Jan 2026 20:03:43 +0000
Message-ID: <475986.c3708383231@nixpkgs.nixlore.dev>
In-Reply-To: <475986@nixpkgs.nixlore.dev>
References: <475986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475986#issuecomment-3708383231
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 475986`
Commit: `e296eb55af79b1e7b5d88f4d8266e24447368a5c`

---
### `x86_64-linux`

  :x: 20 packages failed to build:

- python313Packages.executorch
- python313Packages.executorch.dist
- python313Packages.kagglehub
- python313Packages.kagglehub.dist
- python313Packages.model-signing
- python313Packages.model-signing.dist
- python313Packages.sigstore
- python313Packages.sigstore.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python313Packages.tuf
- python313Packages.tuf.dist
- python314Packages.kagglehub
- python314Packages.kagglehub.dist
- python314Packages.model-signing
- python314Packages.model-signing.dist
- python314Packages.sigstore
- python314Packages.sigstore.dist
- python314Packages.tuf
- python314Packages.tuf.dist

  :white_check_mark: 4 packages built:

- python313Packages.securesystemslib
- python313Packages.securesystemslib.dist
- python314Packages.securesystemslib
- python314Packages.securesystemslib.dist

---

Error logs: `x86_64-linux`

python313Packages.tuf
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/bbpbm5i68f3vjswrpg72fnxffxfsb1pp-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/verify_release&quot;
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
	hatchling==1.27.0</pre>
