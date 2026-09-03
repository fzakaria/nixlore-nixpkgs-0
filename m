From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.suntime: init at 1.4.0, python3Packages.pyopensprinkler: 0.7.19 -> 0.7.22, home-assistant-custom-components.opensprinkler: 1.6.1 -> 2.2.0
Date: Thu, 03 Sep 2026 17:02:42 +0000
Message-ID: <559596.c5529224912@nixpkgs.nixlore.dev>
In-Reply-To: <559596@nixpkgs.nixlore.dev>
References: <559596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559596#issuecomment-5529224912
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 559596`
Commit: `f2bfe9e6e10acf94e847687701dc0eb5cf362f29`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-custom-components.opensprinkler

  :white_check_mark: 2 packages built:

- python313Packages.pyopensprinkler
- python314Packages.pyopensprinkler

---

home-assistant-custom-components.opensprinkler
<pre>shrinking RPATHs of ELF executables and libraries in /nix/store/d7vyzbikgkdcfyqf0zibij62j68alhyv-python3.14-vinteo-opensprinkler-2.2.0
checking for references to /build/ in /nix/store/d7vyzbikgkdcfyqf0zibij62j68alhyv-python3.14-vinteo-opensprinkler-2.2.0...
patching script interpreter paths in /nix/store/d7vyzbikgkdcfyqf0zibij62j68alhyv-python3.14-vinteo-opensprinkler-2.2.0
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Running phase: manifestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;manifestCheckPhase&quot; }
Executing manifestCheckPhase
Checking manifests ./custom_components/opensprinkler/manifest.json
  - suntime==1.3.2 not installed</pre>
