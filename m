From: "robsliwi" <robsliwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ansible-compat: backport updates up to 25.8.1
Date: Wed, 19 Nov 2025 15:52:38 +0000
Message-ID: <463085.c3553448954@nixpkgs.nixlore.dev>
In-Reply-To: <463085@nixpkgs.nixlore.dev>
References: <463085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463085#issuecomment-3553448954
X-GitHub-Login: robsliwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 463085`
Commit: `eb482a2d796c383e4d637b08402ce745f3407f30`

---
### `x86_64-linux`

  :x: 16 packages failed to build:

- ansible-lint
- ansible-lint.dist
- ansible-navigator
- ansible-navigator.dist
- molecule (python312Packages.molecule)
- molecule.dist (python312Packages.molecule.dist)
- python312Packages.ansible-compat
- python312Packages.ansible-compat.dist
- python312Packages.pytest-ansible
- python312Packages.pytest-ansible.dist
- python313Packages.ansible-compat
- python313Packages.ansible-compat.dist
- python313Packages.molecule
- python313Packages.molecule.dist
- python313Packages.pytest-ansible
- python313Packages.pytest-ansible.dist

---

Error logs: `x86_64-linux`

python312Packages.ansible-compat
<pre>adding &#x27;ansible_compat/prerun.py&#x27;
adding &#x27;ansible_compat/py.typed&#x27;
adding &#x27;ansible_compat/runtime.py&#x27;
adding &#x27;ansible_compat/schema.py&#x27;
adding &#x27;ansible_compat/types.py&#x27;
adding &#x27;ansible_compat/utils.py&#x27;
adding &#x27;ansible_compat-25.8.2.dist-info/licenses/LICENSE&#x27;
adding &#x27;ansible_compat-25.8.2.dist-info/METADATA&#x27;
adding &#x27;ansible_compat-25.8.2.dist-info/WHEEL&#x27;
adding &#x27;ansible_compat-25.8.2.dist-info/top_level.txt&#x27;
adding &#x27;ansible_compat-25.8.2.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built ansible_compat-25.8.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for ansible_compat-25.8.2-py3-none-any.whl
  - packaging&gt;=25.0 not satisfied by version 24.2</pre>
