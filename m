From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-lsp-server: fix test with jedi 0.20.0
Date: Thu, 21 May 2026 13:38:52 +0000
Message-ID: <522650.c4508820717@nixpkgs.nixlore.dev>
In-Reply-To: <522650@nixpkgs.nixlore.dev>
References: <522650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522650#issuecomment-4508820717
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 522650`
Commit: `2aba8c3e0989d90074742064a1f8e775d5e64109`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- spyder (python313Packages.spyder)
- spyder.dist (python313Packages.spyder.dist)
- python314Packages.spyder
- python314Packages.spyder.dist

  :white_check_mark: 36 packages built:

- python313Packages.pyls-flake8
- python313Packages.pyls-flake8.dist
- python313Packages.pyls-isort
- python313Packages.pyls-isort.dist
- python313Packages.pyls-memestra
- python313Packages.pyls-memestra.dist
- python313Packages.pyls-spyder
- python313Packages.pyls-spyder.dist
- python313Packages.pylsp-mypy
- python313Packages.pylsp-mypy.dist
- python313Packages.pylsp-rope
- python313Packages.pylsp-rope.dist
- python313Packages.python-lsp-black
- python313Packages.python-lsp-black.dist
- python313Packages.python-lsp-ruff
- python313Packages.python-lsp-ruff.dist
- python313Packages.python-lsp-server
- python313Packages.python-lsp-server.dist
- python314Packages.pyls-flake8
- python314Packages.pyls-flake8.dist
- python314Packages.pyls-isort
- python314Packages.pyls-isort.dist
- python314Packages.pyls-memestra
- python314Packages.pyls-memestra.dist
- python314Packages.pyls-spyder
- python314Packages.pyls-spyder.dist
- python314Packages.pylsp-mypy
- python314Packages.pylsp-mypy.dist
- python314Packages.pylsp-rope
- python314Packages.pylsp-rope.dist
- python314Packages.python-lsp-black
- python314Packages.python-lsp-black.dist
- python314Packages.python-lsp-ruff
- python314Packages.python-lsp-ruff.dist
- python314Packages.python-lsp-server
- python314Packages.python-lsp-server.dist

---

Error logs: `x86_64-linux`

spyder
<pre>adding &#x27;spyder-6.1.2.dist-info/licenses/AUTHORS.txt&#x27;
adding &#x27;spyder-6.1.2.dist-info/licenses/LICENSE.txt&#x27;
adding &#x27;spyder-6.1.2.dist-info/licenses/NOTICE.txt&#x27;
adding &#x27;spyder-6.1.2.dist-info/METADATA&#x27;
adding &#x27;spyder-6.1.2.dist-info/WHEEL&#x27;
adding &#x27;spyder-6.1.2.dist-info/entry_points.txt&#x27;
adding &#x27;spyder-6.1.2.dist-info/top_level.txt&#x27;
adding &#x27;spyder-6.1.2.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built spyder-6.1.2-py3-none-any.whl
Finished creating a wheel...
/build/spyder-6.1.2/dist /build/spyder-6.1.2
Unpacking to: unpacked/spyder-6.1.2...OK
Repacking wheel as ./spyder-6.1.2-py3-none-any.whl...OK
/build/spyder-6.1.2
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for spyder-6.1.2-py3-none-any.whl
  - jedi&lt;0.20.0,&gt;=0.17.2 not satisfied by version 0.20.0</pre>
