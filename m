From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hatch: disable failing tests
Date: Fri, 27 Mar 2026 22:41:16 +0000
Message-ID: <504225.c4145741970@nixpkgs.nixlore.dev>
In-Reply-To: <504225@nixpkgs.nixlore.dev>
References: <504225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504225#issuecomment-4145741970
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 504225`
Commit: `f4c1db4b5039602e9aaa47638c58daa9f742161b`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.ipycanvas
- python314Packages.ipycanvas.dist

  :white_check_mark: 4 packages built:

- hatch
- hatch.dist
- python313Packages.ipycanvas
- python313Packages.ipycanvas.dist

---

Error logs: `x86_64-linux`

python314Packages.ipycanvas
<pre>source root is ipycanvas-0.14.3
setting SOURCE_DATE_EPOCH to timestamp 1580601600 of file &quot;ipycanvas-0.14.3/yarn.lock&quot;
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
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 0.14.3
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

ERROR Missing dependencies:
        hatch</pre>
