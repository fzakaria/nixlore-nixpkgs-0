From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tiered-debug: 1.4.0 -> 1.5.1
Date: Thu, 06 Aug 2026 07:38:24 +0000
Message-ID: <549687.c5201799355@nixpkgs.nixlore.dev>
In-Reply-To: <549687@nixpkgs.nixlore.dev>
References: <549687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549687#issuecomment-5201799355
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 549687`
Commit: `cca753ed369ea66fc60805ec549c41bddbd6d1b6`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- elasticsearch-curator
- python313Packages.es-client
- python314Packages.es-client

  :white_check_mark: 2 packages built:

- python313Packages.tiered-debug
- python314Packages.tiered-debug

---

python313Packages.es-client
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built es_client-9.0.2-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/es_client-9.0.2...OK
Repacking wheel as ./es_client-9.0.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for es_client-9.0.2-py3-none-any.whl
  - elasticsearch9 not installed</pre>
