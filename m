From: "Macbucheron1" <Macbucheron1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.supabase: 2.28.3 -> 2.29.0
Date: Sat, 25 Apr 2026 18:25:29 +0000
Message-ID: <513421.c4320278722@nixpkgs.nixlore.dev>
In-Reply-To: <513421@nixpkgs.nixlore.dev>
References: <513421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513421#issuecomment-4320278722
X-GitHub-Login: Macbucheron1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 513421`
Commit: `6ed4eb226563a52a762069cde684a660b70570a8`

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
  - requests~=2.32.5 not satisfied by version 2.33.1</pre>
