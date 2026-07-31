From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.signxml: 4.5.1 -> 5.1.0; fixes for pyhanko, python-pskc
Date: Fri, 31 Jul 2026 22:05:02 +0000
Message-ID: <547907.c5147859286@nixpkgs.nixlore.dev>
In-Reply-To: <547907@nixpkgs.nixlore.dev>
References: <547907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547907#issuecomment-5147859286
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 547907`
Commit: `bda839f89e9021f7151c829bdf04670ac93d8c5b`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- gam
- sasview

  :white_check_mark: 18 packages built:

- gen-oath-safe
- maigret
- pyhanko-cli
- python313Packages.pyhanko
- python313Packages.python-pskc
- python313Packages.roadtools
- python313Packages.roadtx
- python313Packages.signxml
- python313Packages.xhtml2pdf
- python314Packages.pyhanko
- python314Packages.python-pskc
- python314Packages.roadtools
- python314Packages.roadtx
- python314Packages.signxml
- python314Packages.xhtml2pdf
- roadtools
- yubikey-manager
- yubioath-flutter

---

gam
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built gam7-7.43.4-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for gam7-7.43.4-py3-none-any.whl
  - chardet==5.2.0 not satisfied by version 6.0.0.post1</pre>
