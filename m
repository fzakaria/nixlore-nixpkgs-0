From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.flask-bcrypt:_backport_upstream?= =?utf-8?q?_test_fix_for_long_pas=E2=80=A6?=
Date: Sun, 30 Nov 2025 20:20:00 +0000
Message-ID: <466635.c3593286255@nixpkgs.nixlore.dev>
In-Reply-To: <466635@nixpkgs.nixlore.dev>
References: <466635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466635#issuecomment-3593286255
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 466635`
Commit: `dc05a1be8b0aed10ce92eb794d4f32cb5665573f`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- fittrackee
- fittrackee.dist

  :white_check_mark: 4 packages built:

- python312Packages.flask-bcrypt
- python312Packages.flask-bcrypt.dist
- python313Packages.flask-bcrypt
- python313Packages.flask-bcrypt.dist

---

Error logs: `x86_64-linux`

fittrackee
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built fittrackee-0.11.2-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/fittrackee-0.11.2...OK
Repacking wheel as ./fittrackee-0.11.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for fittrackee-0.11.2-py3-none-any.whl
  - xmltodict&lt;0.15.0,&gt;=0.14.2 not satisfied by version 1.0.2</pre>
