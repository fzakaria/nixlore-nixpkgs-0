From: "DataHearth" <DataHearth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylette: 5.1.1 -> 5.1.2
Date: Sat, 28 Mar 2026 20:09:27 +0000
Message-ID: <503522.c4148730402@nixpkgs.nixlore.dev>
In-Reply-To: <503522@nixpkgs.nixlore.dev>
References: <503522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503522#issuecomment-4148730402
X-GitHub-Login: DataHearth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 503522`
Commit: `18f81feb891a27c2d4f148243d29c31edfcb130a`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- beatprints
- beatprints.dist

  :white_check_mark: 4 packages built:

- python313Packages.pylette
- python313Packages.pylette.dist
- python314Packages.pylette
- python314Packages.pylette.dist

---

Error logs: `x86_64-linux`

beatprints
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built beatprints-1.1.5-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/beatprints-1.1.5...OK
Repacking wheel as ./beatprints-1.1.5-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for beatprints-1.1.5-py3-none-any.whl
  - pylette&lt;5.0.0,&gt;=4.0.0 not satisfied by version 5.1.2</pre>
