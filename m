From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apm-cli: 0.33.0 -> 0.35.0
Date: Sun, 25 Oct 2026 11:16:20 +0000
Message-ID: <578751.c6396945331@nixpkgs.nixlore.dev>
In-Reply-To: <578751@nixpkgs.nixlore.dev>
References: <578751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578751#issuecomment-6396945331
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578751`
Commit: `012d7a35e3fd7eba30f60a3b4fdd2cf097b1c1d8`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- apm-cli

---

apm-cli
<pre>adding &#x27;apm_cli-0.35.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;apm_cli-0.35.0.dist-info/licenses/NOTICE&#x27;
adding &#x27;apm_cli-0.35.0.dist-info/METADATA&#x27;
adding &#x27;apm_cli-0.35.0.dist-info/WHEEL&#x27;
adding &#x27;apm_cli-0.35.0.dist-info/entry_points.txt&#x27;
adding &#x27;apm_cli-0.35.0.dist-info/top_level.txt&#x27;
adding &#x27;apm_cli-0.35.0.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built apm_cli-0.35.0-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-77918-1630133694/source/dist /nix/var/nix/builds/nix-77918-1630133694/source
Unpacking to: unpacked/apm_cli-0.35.0...OK
Repacking wheel as ./apm_cli-0.35.0-py3-none-any.whl...OK
/nix/var/nix/builds/nix-77918-1630133694/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for apm_cli-0.35.0-py3-none-any.whl
  - websockets&lt;17,&gt;=12 not satisfied by version 17.0.1</pre>
