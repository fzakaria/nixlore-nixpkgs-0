From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.craft-grammar: 2.0.3 -> 2.1.0
Date: Sat, 23 Aug 2025 15:26:43 +0000
Message-ID: <433620.c3217111006@nixpkgs.nixlore.dev>
In-Reply-To: <433620@nixpkgs.nixlore.dev>
References: <433620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433620#issuecomment-3217111006
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 433620`
Commit: `5fce6770f2199e2752cd9595e46e575000e92d85`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- snapcraft
- snapcraft.dist

  :white_check_mark: 12 packages built:

- charmcraft
- charmcraft.dist
- python312Packages.craft-application
- python312Packages.craft-application.dist
- python312Packages.craft-grammar
- python312Packages.craft-grammar.dist
- python313Packages.craft-application
- python313Packages.craft-application.dist
- python313Packages.craft-grammar
- python313Packages.craft-grammar.dist
- rockcraft
- rockcraft.dist

---

Error logs: `x86_64-linux`

snapcraft
<pre>adding 'snapcraft_legacy/yaml_utils/__init__.py'
adding 'snapcraft_legacy/yaml_utils/errors.py'
adding 'snapcraft-8.10.2.dist-info/METADATA'
adding 'snapcraft-8.10.2.dist-info/WHEEL'
adding 'snapcraft-8.10.2.dist-info/entry_points.txt'
adding 'snapcraft-8.10.2.dist-info/top_level.txt'
adding 'snapcraft-8.10.2.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built snapcraft-8.10.2-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/snapcraft-8.10.2...OK
Repacking wheel as ./snapcraft-8.10.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for snapcraft-8.10.2-py3-none-any.whl
  - setuptools<80.9.0,>=69.0 not satisfied by version 80.9.0.post0</pre>
