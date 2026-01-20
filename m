From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.weasyprint: 66.0 -> 68.0
Date: Tue, 20 Jan 2026 10:04:44 +0000
Message-ID: <481900.c3772029249@nixpkgs.nixlore.dev>
In-Reply-To: <481900@nixpkgs.nixlore.dev>
References: <481900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481900#issuecomment-3772029249
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you try to build it again after the rebase?

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 481900`
Commit: `f92bcde76eb491af7a23635aa331666c885afbdb`

---
### `x86_64-linux`

  :x: 34 packages failed to build:

- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- md2pdf (python313Packages.md2pdf)
- md2pdf.dist (python313Packages.md2pdf.dist)
- python313Packages.django-weasyprint
- python313Packages.django-weasyprint.dist
- python313Packages.dnachisel
- python313Packages.dnachisel.dist
- python313Packages.flametree
- python313Packages.flametree.dist
- python313Packages.presenterm-export
- python313Packages.presenterm-export.dist
- trytond (python313Packages.trytond)
- trytond.dist (python313Packages.trytond.dist)
- python313Packages.weasyprint
- python313Packages.weasyprint.dist
- python314Packages.django-weasyprint
- python314Packages.django-weasyprint.dist
- python314Packages.dnachisel
- python314Packages.dnachisel.dist
- python314Packages.flametree
- python314Packages.flametree.dist
- python314Packages.md2pdf
- python314Packages.md2pdf.dist
- python314Packages.presenterm-export
- python314Packages.presenterm-export.dist
- python314Packages.trytond
- python314Packages.trytond.dist
- python314Packages.weasyprint
- python314Packages.weasyprint.dist
- render50
- render50.dist

---
### `aarch64-linux`

  :x: 34 packages failed to build:

- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- md2pdf (python313Packages.md2pdf)
- md2pdf.dist (python313Packages.md2pdf.dist)
- python313Packages.django-weasyprint
- python313Packages.django-weasyprint.dist
- python313Packages.dnachisel
- python313Packages.dnachisel.dist
- python313Packages.flametree
- python313Packages.flametree.dist
- python313Packages.presenterm-export
- python313Packages.presenterm-export.dist
- trytond (python313Packages.trytond)
- trytond.dist (python313Packages.trytond.dist)
- python313Packages.weasyprint
- python313Packages.weasyprint.dist
- python314Packages.django-weasyprint
- python314Packages.django-weasyprint.dist
- python314Packages.dnachisel
- python314Packages.dnachisel.dist
- python314Packages.flametree
- python314Packages.flametree.dist
- python314Packages.md2pdf
- python314Packages.md2pdf.dist
- python314Packages.presenterm-export
- python314Packages.presenterm-export.dist
- python314Packages.trytond
- python314Packages.trytond.dist
- python314Packages.weasyprint
- python314Packages.weasyprint.dist
- render50
- render50.dist

---
### `aarch64-darwin`

  :x: 28 packages failed to build:

- froide-govplan
- froide-govplan.dist
- md2pdf (python313Packages.md2pdf)
- md2pdf.dist (python313Packages.md2pdf.dist)
- python313Packages.django-weasyprint
- python313Packages.django-weasyprint.dist
- python313Packages.dnachisel
- python313Packages.dnachisel.dist
- python313Packages.flametree
- python313Packages.flametree.dist
- python313Packages.presenterm-export
- python313Packages.presenterm-export.dist
- python313Packages.weasyprint
- python313Packages.weasyprint.dist
- python314Packages.django-weasyprint
- python314Packages.django-weasyprint.dist
- python314Packages.dnachisel
- python314Packages.dnachisel.dist
- python314Packages.flametree
- python314Packages.flametree.dist
- python314Packages.md2pdf
- python314Packages.md2pdf.dist
- python314Packages.presenterm-export
- python314Packages.presenterm-export.dist
- python314Packages.weasyprint
- python314Packages.weasyprint.dist
- render50
- render50.dist

---

Error logs: `x86_64-linux`

python313Packages.weasyprint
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
Successfully built weasyprint-68.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for weasyprint-68.0-py3-none-any.whl
  - tinycss2&gt;=1.5.0 not satisfied by version 1.4.0</pre>

---

Error logs: `aarch64-linux`

python313Packages.weasyprint
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
no configure script, doing nothing
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built weasyprint-68.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonRuntimeDepsCheckHook&quot;}
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for weasyprint-68.0-py3-none-any.whl
  - tinycss2&gt;=1.5.0 not satisfied by version 1.4.0</pre>

---

Error logs: `aarch64-darwin`

python313Packages.weasyprint
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
no configure script, doing nothing
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built weasyprint-68.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonRuntimeDepsCheckHook&quot;}
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for weasyprint-68.0-py3-none-any.whl
  - tinycss2&gt;=1.5.0 not satisfied by version 1.4.0</pre>
