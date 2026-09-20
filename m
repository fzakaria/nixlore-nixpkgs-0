From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gel-server: init at 7.1
Date: Sun, 20 Sep 2026 00:08:13 +0000
Message-ID: <564944.c5746301023@nixpkgs.nixlore.dev>
In-Reply-To: <564944@nixpkgs.nixlore.dev>
References: <564944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564944#issuecomment-5746301023
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 564944 --additional-package nixosTests.gel-server`
Commit: [`145315c8b22003231c65db6f5a6b95ef224d63d6`](https://github.com/NixOS/nixpkgs/commit/145315c8b22003231c65db6f5a6b95ef224d63d6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/145315c8b22003231c65db6f5a6b95ef224d63d6..pull/564944/head))
Merge: [`fea0781178f01ce295c03cba48f07b1495542029`](https://github.com/NixOS/nixpkgs/commit/fea0781178f01ce295c03cba48f07b1495542029)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/35467831628

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-564944-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/pi5b4hs7jfp2ncnb0czrdi8r3mvvbjxg-gel-postgresql-17.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-564944-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/n31jbwqvd9nrn5hfcs89xnn32ymv0743-gel-postgresql-17.4
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 11 packages failed to build:

- gel-server
- gel-server.dist
- nixosTests.gel-server
- python313Packages.gel
- python313Packages.gel.dist
- python313Packages.parsing
- python313Packages.parsing.dist
- python314Packages.gel
- python314Packages.gel.dist
- python314Packages.parsing
- python314Packages.parsing.dist

  :white_check_mark: 1 package built:

- gel-postgresql

---

Error logs: `x86_64-linux`

python313Packages.parsing
<pre>adding &#x27;parsing/tests/specs/__init__.py&#x27;
adding &#x27;parsing/tests/specs/a.py&#x27;
adding &#x27;parsing/tests/specs/b.py&#x27;
adding &#x27;parsing/tests/specs/d.py&#x27;
adding &#x27;parsing/tests/specs/h.py&#x27;
adding &#x27;parsing/tests/specs/i.py&#x27;
adding &#x27;parsing-2.0.4.dist-info/licenses/LICENSE&#x27;
adding &#x27;parsing-2.0.4.dist-info/METADATA&#x27;
adding &#x27;parsing-2.0.4.dist-info/WHEEL&#x27;
adding &#x27;parsing-2.0.4.dist-info/top_level.txt&#x27;
adding &#x27;parsing-2.0.4.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built parsing-2.0.4-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for parsing-2.0.4-py3-none-any.whl
  - mypy-extensions not installed</pre>

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 11 packages failed to build:

- gel-server
- gel-server.dist
- nixosTests.gel-server
- python313Packages.gel
- python313Packages.gel.dist
- python313Packages.parsing
- python313Packages.parsing.dist
- python314Packages.gel
- python314Packages.gel.dist
- python314Packages.parsing
- python314Packages.parsing.dist

  :white_check_mark: 1 package built:

- gel-postgresql

---

Error logs: `aarch64-linux`

python313Packages.parsing
<pre>adding &#x27;parsing/tests/specs/__init__.py&#x27;
adding &#x27;parsing/tests/specs/a.py&#x27;
adding &#x27;parsing/tests/specs/b.py&#x27;
adding &#x27;parsing/tests/specs/d.py&#x27;
adding &#x27;parsing/tests/specs/h.py&#x27;
adding &#x27;parsing/tests/specs/i.py&#x27;
adding &#x27;parsing-2.0.4.dist-info/licenses/LICENSE&#x27;
adding &#x27;parsing-2.0.4.dist-info/METADATA&#x27;
adding &#x27;parsing-2.0.4.dist-info/WHEEL&#x27;
adding &#x27;parsing-2.0.4.dist-info/top_level.txt&#x27;
adding &#x27;parsing-2.0.4.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built parsing-2.0.4-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for parsing-2.0.4-py3-none-any.whl
  - mypy-extensions not installed</pre>
