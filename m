From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.7.21 -> 0.8.0
Date: Fri, 18 Jul 2025 12:46:08 +0000
Message-ID: <426319.c3089375302@nixpkgs.nixlore.dev>
In-Reply-To: <426319@nixpkgs.nixlore.dev>
References: <426319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426319#issuecomment-3089375302
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 426319 --skip-package servo --skip-package-regex home-assistant.*`
Commit: `25cbeca1edd28c9f359b326eaf9de02ab4203238`

---
### `aarch64-darwin`

  :x: 28 packages failed to build:

- private-gpt
- private-gpt.dist
- python312Packages.ffmpy
- python312Packages.ffmpy.dist
- python312Packages.gradio
- python312Packages.gradio-client
- python312Packages.gradio-client.dist
- python312Packages.gradio-pdf
- python312Packages.gradio-pdf.dist
- python312Packages.gradio.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python313Packages.ffmpy
- python313Packages.ffmpy.dist
- python313Packages.gradio
- python313Packages.gradio-client
- python313Packages.gradio-client.dist
- python313Packages.gradio-pdf
- python313Packages.gradio-pdf.dist
- python313Packages.gradio.dist
- python313Packages.private-gpt
- python313Packages.private-gpt.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- zotify
- zotify.dist

  :white_check_mark: 29 packages built:

- hatch
- hatch.dist
- prefect
- prefect.dist
- python312Packages.snakemake
- python312Packages.snakemake-storage-plugin-s3
- python312Packages.snakemake-storage-plugin-s3.dist
- python312Packages.snakemake-storage-plugin-xrootd
- python312Packages.snakemake-storage-plugin-xrootd.dist
- python312Packages.snakemake.dist
- python312Packages.uv
- python312Packages.uv-build
- python312Packages.uv-build.dist
- python312Packages.uv.dist
- python312Packages.yte
- python312Packages.yte.dist
- snakemake (python313Packages.snakemake)
- python313Packages.snakemake-storage-plugin-s3
- python313Packages.snakemake-storage-plugin-s3.dist
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.snakemake-storage-plugin-xrootd.dist
- snakemake.dist (python313Packages.snakemake.dist)
- python313Packages.uv
- python313Packages.uv-build
- python313Packages.uv-build.dist
- python313Packages.uv.dist
- python313Packages.yte
- python313Packages.yte.dist
- uv

---

Error logs: `aarch64-darwin`

python312Packages.ffmpy
<pre>@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/qrfzmw91q6qwwdgn54h1m3z2n4669x2p-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/uv.lock"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

ERROR Missing dependencies:
	uv_build<0.8.0,>=0.7.9</pre>
