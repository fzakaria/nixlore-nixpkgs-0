From: "Hobr" <Hobr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyiceberg: relax cachetools dependency
Date: Tue, 21 Jul 2026 14:22:44 +0000
Message-ID: <544231.c5035206000@nixpkgs.nixlore.dev>
In-Reply-To: <544231@nixpkgs.nixlore.dev>
References: <544231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544231#issuecomment-5035206000
X-GitHub-Login: Hobr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 544231`
Commit: `8857888b9f50b5f04808021c7a382aa94bf336c9`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- exegol
- python313Packages.daft
- python314Packages.daft

  :white_check_mark: 6 packages built:

- python313Packages.pyiceberg
- python313Packages.storage3
- python313Packages.supabase
- python314Packages.pyiceberg
- python314Packages.storage3
- python314Packages.supabase

---

exegol
<pre> - Adding exegol/utils/__init__.py -&gt; exegol/utils/__init__.py
 - Adding exegol/utils/argParse.py -&gt; exegol/utils/argParse.py
 - Adding exegol/utils/docs/eula.md -&gt; exegol/utils/docs/eula.md
 - Adding exegol/utils/imgsync/ImageScriptSync.py -&gt; exegol/utils/imgsync/ImageScriptSync.py
 - Adding exegol/utils/imgsync/__init__.py -&gt; exegol/utils/imgsync/__init__.py
 - Adding exegol/utils/imgsync/entrypoint.sh -&gt; exegol/utils/imgsync/entrypoint.sh
 - Adding exegol/utils/imgsync/spawn.sh -&gt; exegol/utils/imgsync/spawn.sh
 - Adding exegol-5.1.10.dist-info/RECORD -&gt; exegol-5.1.10.dist-info/RECORD
Successfully built exegol-5.1.10-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/exegol-5.1.10...OK
Repacking wheel as ./exegol-5.1.10-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for exegol-5.1.10-py3-none-any.whl
  - docker~=7.1.0 not satisfied by version 7.2.0</pre>
