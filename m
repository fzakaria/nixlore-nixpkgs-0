From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdm: 2.26.6 -> 2.26.9
Date: Thu, 23 Apr 2026 02:25:30 +0000
Message-ID: <505960.c4301331156@nixpkgs.nixlore.dev>
In-Reply-To: <505960@nixpkgs.nixlore.dev>
References: <505960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505960#issuecomment-4301331156
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 505960`
Commit: `60a92b928118e16eb6e90473ed8c7d8ddd74fa7c`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- pdm
- pdm.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- pdm
- pdm.dist

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- pdm
- pdm.dist

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- pdm
- pdm.dist

---

Error logs: `x86_64-linux`

pdm
<pre> - Adding src/pdm/resolver/providers.py -&gt; pdm/resolver/providers.py
 - Adding src/pdm/resolver/python.py -&gt; pdm/resolver/python.py
 - Adding src/pdm/resolver/reporters.py -&gt; pdm/resolver/reporters.py
 - Adding src/pdm/resolver/resolvelib.py -&gt; pdm/resolver/resolvelib.py
 - Adding src/pdm/resolver/uv.py -&gt; pdm/resolver/uv.py
 - Adding src/pdm/signals.py -&gt; pdm/signals.py
 - Adding src/pdm/termui.py -&gt; pdm/termui.py
 - Adding src/pdm/utils.py -&gt; pdm/utils.py
 - Adding pdm-2.26.7.dist-info/RECORD -&gt; pdm-2.26.7.dist-info/RECORD
Successfully built pdm-2.26.7-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/pdm-2.26.7...OK
Repacking wheel as ./pdm-2.26.7-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pdm-2.26.7-py3-none-any.whl
  - installer&lt;0.8,&gt;=0.7 not satisfied by version 1.0.0</pre>

---

Error logs: `x86_64-darwin`

pdm
<pre> - Adding src/pdm/resolver/providers.py -&gt; pdm/resolver/providers.py
 - Adding src/pdm/resolver/python.py -&gt; pdm/resolver/python.py
 - Adding src/pdm/resolver/reporters.py -&gt; pdm/resolver/reporters.py
 - Adding src/pdm/resolver/resolvelib.py -&gt; pdm/resolver/resolvelib.py
 - Adding src/pdm/resolver/uv.py -&gt; pdm/resolver/uv.py
 - Adding src/pdm/signals.py -&gt; pdm/signals.py
 - Adding src/pdm/termui.py -&gt; pdm/termui.py
 - Adding src/pdm/utils.py -&gt; pdm/utils.py
 - Adding pdm-2.26.7.dist-info/RECORD -&gt; pdm-2.26.7.dist-info/RECORD
Successfully built pdm-2.26.7-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-42953-3990518506/source/dist /nix/var/nix/builds/nix-42953-3990518506/source
Unpacking to: unpacked/pdm-2.26.7...OK
Repacking wheel as ./pdm-2.26.7-py3-none-any.whl...OK
/nix/var/nix/builds/nix-42953-3990518506/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pdm-2.26.7-py3-none-any.whl
  - installer&lt;0.8,&gt;=0.7 not satisfied by version 1.0.0</pre>

---

Error logs: `aarch64-darwin`

pdm
<pre> - Adding src/pdm/resolver/providers.py -&gt; pdm/resolver/providers.py
 - Adding src/pdm/resolver/python.py -&gt; pdm/resolver/python.py
 - Adding src/pdm/resolver/reporters.py -&gt; pdm/resolver/reporters.py
 - Adding src/pdm/resolver/resolvelib.py -&gt; pdm/resolver/resolvelib.py
 - Adding src/pdm/resolver/uv.py -&gt; pdm/resolver/uv.py
 - Adding src/pdm/signals.py -&gt; pdm/signals.py
 - Adding src/pdm/termui.py -&gt; pdm/termui.py
 - Adding src/pdm/utils.py -&gt; pdm/utils.py
 - Adding pdm-2.26.7.dist-info/RECORD -&gt; pdm-2.26.7.dist-info/RECORD
Successfully built pdm-2.26.7-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-42527-652739950/source/dist /nix/var/nix/builds/nix-42527-652739950/source
Unpacking to: unpacked/pdm-2.26.7...OK
Repacking wheel as ./pdm-2.26.7-py3-none-any.whl...OK
/nix/var/nix/builds/nix-42527-652739950/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pdm-2.26.7-py3-none-any.whl
  - installer&lt;0.8,&gt;=0.7 not satisfied by version 1.0.0</pre>
