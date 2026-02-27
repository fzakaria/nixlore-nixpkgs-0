From: "Macbucheron1" <Macbucheron1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] supabase-py: 2.27.2 -> 2.28.0
Date: Fri, 27 Feb 2026 13:02:02 +0000
Message-ID: <494511.c3972851605@nixpkgs.nixlore.dev>
In-Reply-To: <494511@nixpkgs.nixlore.dev>
References: <494511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494511#issuecomment-3972851605
X-GitHub-Login: Macbucheron1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 494511`
Commit: `89f6b2876cefae1ccee1f852ca54f3e9b43cd7f3`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- exegol
- exegol.dist

  :white_check_mark: 20 packages built:

- python313Packages.postgrest
- python313Packages.postgrest.dist
- python313Packages.realtime
- python313Packages.realtime.dist
- python313Packages.storage3
- python313Packages.storage3.dist
- python313Packages.supabase
- python313Packages.supabase-auth
- python313Packages.supabase-auth.dist
- python313Packages.supabase-functions
- python313Packages.supabase-functions.dist
- python313Packages.supabase.dist
- python314Packages.postgrest
- python314Packages.postgrest.dist
- python314Packages.realtime
- python314Packages.realtime.dist
- python314Packages.supabase-auth
- python314Packages.supabase-auth.dist
- python314Packages.supabase-functions
- python314Packages.supabase-functions.dist

---

Error logs: `x86_64-linux`

exegol
<pre> - Adding exegol/utils/__init__.py -&gt; exegol/utils/__init__.py
 - Adding exegol/utils/argParse.py -&gt; exegol/utils/argParse.py
 - Adding exegol/utils/docs/eula.md -&gt; exegol/utils/docs/eula.md
 - Adding exegol/utils/imgsync/ImageScriptSync.py -&gt; exegol/utils/imgsync/ImageScriptSync.py
 - Adding exegol/utils/imgsync/__init__.py -&gt; exegol/utils/imgsync/__init__.py
 - Adding exegol/utils/imgsync/entrypoint.sh -&gt; exegol/utils/imgsync/entrypoint.sh
 - Adding exegol/utils/imgsync/spawn.sh -&gt; exegol/utils/imgsync/spawn.sh
 - Adding exegol-5.1.2.dist-info/RECORD -&gt; exegol-5.1.2.dist-info/RECORD
Successfully built exegol-5.1.2-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/exegol-5.1.2...OK
Repacking wheel as ./exegol-5.1.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for exegol-5.1.2-py3-none-any.whl
  - pydantic~=2.11.1 not satisfied by version 2.12.5</pre>
