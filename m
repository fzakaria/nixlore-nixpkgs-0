From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyngrok: 7.5.0 -> 7.5.1
Date: Tue, 10 Mar 2026 21:05:05 +0000
Message-ID: <498350.c4034464244@nixpkgs.nixlore.dev>
In-Reply-To: <498350@nixpkgs.nixlore.dev>
References: <498350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498350#issuecomment-4034464244
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 498350`
Commit: `ab619960e5460a933c707408d27983a25577be31`

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python313Packages.kopf
- python313Packages.kopf.dist
- python314Packages.kopf
- python314Packages.kopf.dist

  :white_check_mark: 10 packages built:

- python313Packages.meshcat
- python313Packages.meshcat.dist
- python313Packages.pyngrok
- python313Packages.pyngrok.dist
- python313Packages.twilio
- python313Packages.twilio.dist
- python314Packages.meshcat
- python314Packages.meshcat.dist
- python314Packages.pyngrok
- python314Packages.pyngrok.dist

---

Error logs: `aarch64-darwin`

python313Packages.kopf
<pre>Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: kopf
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=tests/admission/test_certificates.py --ignore-glob=tests/e2e/test_examples.py --ignore-glob=tests/admission/test_webhook_detection.py --ignore-glob=tests/admission/test_webhook_ngrok.py --ignore-glob=tests/admission/test_webhook_server.py
ERROR: usage: __main__.py [options] [file_or_dir] [file_or_dir] [...]
__main__.py: error: unrecognized arguments: --looptime
  inifile: /nix/var/nix/builds/nix-20840-4227434632/source/pyproject.toml
  rootdir: /nix/var/nix/builds/nix-20840-4227434632/source
</pre>

python314Packages.kopf
<pre>Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: kopf
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=tests/admission/test_certificates.py --ignore-glob=tests/e2e/test_examples.py --ignore-glob=tests/admission/test_webhook_detection.py --ignore-glob=tests/admission/test_webhook_ngrok.py --ignore-glob=tests/admission/test_webhook_server.py
ERROR: usage: python3.14 -m pytest [options] [file_or_dir] [file_or_dir] [...]
python3.14 -m pytest: error: unrecognized arguments: --looptime
  inifile: /nix/var/nix/builds/nix-20840-4227434636/source/pyproject.toml
  rootdir: /nix/var/nix/builds/nix-20840-4227434636/source
</pre>
