From: "pcboy" <pcboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] harlequin: 2.15.0 -> 2.16.1
Date: Fri, 02 Oct 2026 11:50:17 +0000
Message-ID: <569399.c5951752057@nixpkgs.nixlore.dev>
In-Reply-To: <569399@nixpkgs.nixlore.dev>
References: <569399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569399#issuecomment-5951752057
X-GitHub-Login: pcboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 569399`
Commit: `506508f87695a4e36d88c2eedce8744b9f685bc3`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- harlequin

  :white_check_mark: 5 packages built:

- python313Packages.textual-fastdatatable
- python313Packages.textual-textarea
- python314Packages.textual-fastdatatable
- python314Packages.textual-textarea
- sqlit-tui

---

harlequin
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built harlequin-2.16.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/harlequin-2.16.1...OK
Repacking wheel as ./harlequin-2.16.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for harlequin-2.16.1-py3-none-any.whl
  - wcwidth&lt;0.10,&gt;=0.9.1 not satisfied by version 0.8.2</pre>
