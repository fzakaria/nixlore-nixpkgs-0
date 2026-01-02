From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netcat-openbsd: 1.219-1 -> 1.234-1; fix build with gcc15; modernize
Date: Fri, 02 Jan 2026 10:34:49 +0000
Message-ID: <476197.c3705048753@nixpkgs.nixlore.dev>
In-Reply-To: <476197@nixpkgs.nixlore.dev>
References: <476197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476197#issuecomment-3705048753
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476197`
Commit: [`b890c9c57a1ee1a093b09699e1d51061e5df8f3c`](https://github.com/NixOS/nixpkgs/commit/b890c9c57a1ee1a093b09699e1d51061e5df8f3c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b890c9c57a1ee1a093b09699e1d51061e5df8f3c..pull/476197/head))
Merge: [`b2ef09cb612b135de17904fe344ce250657e7767`](https://github.com/NixOS/nixpkgs/commit/b2ef09cb612b135de17904fe344ce250657e7767)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/20655949111

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- flashfocus
- flashfocus.dist

  :white_check_mark: 2 packages built:

- lbd
- netcat-openbsd

---

Error logs: `x86_64-linux`

flashfocus
<pre>adding &#x27;flashfocus-2.4.1.data/scripts/nc_flash_window&#x27;
adding &#x27;flashfocus-2.4.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;flashfocus-2.4.1.dist-info/METADATA&#x27;
adding &#x27;flashfocus-2.4.1.dist-info/WHEEL&#x27;
adding &#x27;flashfocus-2.4.1.dist-info/entry_points.txt&#x27;
adding &#x27;flashfocus-2.4.1.dist-info/top_level.txt&#x27;
adding &#x27;flashfocus-2.4.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built flashfocus-2.4.1-py3-none-any.whl
Finished creating a wheel...
/build/flashfocus-2.4.1/dist /build/flashfocus-2.4.1
Unpacking to: unpacked/flashfocus-2.4.1...OK
Repacking wheel as ./flashfocus-2.4.1-py3-none-any.whl...OK
/build/flashfocus-2.4.1
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for flashfocus-2.4.1-py3-none-any.whl
  - marshmallow&lt;4.0,&gt;=2.15 not satisfied by version 4.1.2</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- flashfocus
- flashfocus.dist

  :white_check_mark: 2 packages built:

- lbd
- netcat-openbsd

---

Error logs: `aarch64-linux`

flashfocus
<pre>adding &#x27;flashfocus-2.4.1.data/scripts/nc_flash_window&#x27;
adding &#x27;flashfocus-2.4.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;flashfocus-2.4.1.dist-info/METADATA&#x27;
adding &#x27;flashfocus-2.4.1.dist-info/WHEEL&#x27;
adding &#x27;flashfocus-2.4.1.dist-info/entry_points.txt&#x27;
adding &#x27;flashfocus-2.4.1.dist-info/top_level.txt&#x27;
adding &#x27;flashfocus-2.4.1.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built flashfocus-2.4.1-py3-none-any.whl
Finished creating a wheel...
/build/flashfocus-2.4.1/dist /build/flashfocus-2.4.1
Unpacking to: unpacked/flashfocus-2.4.1...OK
Repacking wheel as ./flashfocus-2.4.1-py3-none-any.whl...OK
/build/flashfocus-2.4.1
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for flashfocus-2.4.1-py3-none-any.whl
  - marshmallow&lt;4.0,&gt;=2.15 not satisfied by version 4.1.2</pre>
