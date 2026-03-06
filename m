From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.identify: 2.6.16 -> 2.6.17
Date: Fri, 06 Mar 2026 20:41:27 +0000
Message-ID: <497345.c4014022451@nixpkgs.nixlore.dev>
In-Reply-To: <497345@nixpkgs.nixlore.dev>
References: <497345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497345#issuecomment-4014022451
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 497345`
Commit: `d1980bcd6b4d3c58f1b04c814defe706be18c961`

---
### `x86_64-linux`

  :x: 13 packages failed to build:

- jj-pre-push
- jj-pre-push.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python314Packages.reflex
- python314Packages.reflex-chakra
- python314Packages.reflex-chakra.dist
- python314Packages.reflex.dist
- tt-smi
- tt-smi.dist
- tt-system-tools

  :white_check_mark: 15 packages built:

- changedetection-io
- changedetection-io.dist
- check-jsonschema
- check-jsonschema.dist
- pre-commit
- pre-commit.dist
- python313Packages.identify
- python313Packages.identify.dist
- python313Packages.pyppeteer-ng
- python313Packages.pyppeteer-ng.dist
- python314Packages.identify
- python314Packages.identify.dist
- python314Packages.pyppeteer-ng
- python314Packages.pyppeteer-ng.dist
- tmuxPlugins.tmux-which-key

---

Error logs: `x86_64-linux`

jj-pre-push
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/fifhq9kvn5rm5h91kvxvq4ywbpc9zy77-source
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
	uv_build&lt;0.10.0,&gt;=0.8.2</pre>

tt-smi
<pre>adding &#x27;tt_smi/log.py&#x27;
adding &#x27;tt_smi/tt_smi.py&#x27;
adding &#x27;tt_smi/tt_smi_backend.py&#x27;
adding &#x27;tt_smi/tt_smi_style.css&#x27;
adding &#x27;tt_smi-3.0.30.dist-info/licenses/LICENSE&#x27;
adding &#x27;tt_smi-3.0.30.dist-info/licenses/LICENSE_understanding.txt&#x27;
adding &#x27;tt_smi-3.0.30.dist-info/METADATA&#x27;
adding &#x27;tt_smi-3.0.30.dist-info/WHEEL&#x27;
adding &#x27;tt_smi-3.0.30.dist-info/entry_points.txt&#x27;
adding &#x27;tt_smi-3.0.30.dist-info/top_level.txt&#x27;
adding &#x27;tt_smi-3.0.30.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built tt_smi-3.0.30-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for tt_smi-3.0.30-py3-none-any.whl
  - tt-tools-common==1.4.28 not satisfied by version 1.6.0</pre>
