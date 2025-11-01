From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-25.05] powershell: 7.5.1 -> 7.5.4
Date: Sat, 01 Nov 2025 17:44:03 +0000
Message-ID: <457580.c3476619332@nixpkgs.nixlore.dev>
In-Reply-To: <457580@nixpkgs.nixlore.dev>
References: <457580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457580#issuecomment-3476619332
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 457580`
Commit: [`1e0dbfb1c0d206575fa4bf7773913f1806a8f4f0`](https://github.com/NixOS/nixpkgs/commit/1e0dbfb1c0d206575fa4bf7773913f1806a8f4f0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1e0dbfb1c0d206575fa4bf7773913f1806a8f4f0..pull/457580/head))
Merge: [`b581be7dba88478becb773fb7dd220ac47079e6a`](https://github.com/NixOS/nixpkgs/commit/b581be7dba88478becb773fb7dd220ac47079e6a)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/18999888777

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- atomic-operator
- atomic-operator.dist
- knowsmore
- knowsmore.dist
- netexec
- netexec.dist
- python312Packages.psrpcore
- python312Packages.psrpcore.dist
- python312Packages.pypsrp
- python312Packages.pypsrp.dist

  :white_check_mark: 8 packages built:

- ilspycmd
- powershell
- powershell-editor-services
- python313Packages.psrpcore
- python313Packages.psrpcore.dist
- python313Packages.pypsrp
- python313Packages.pypsrp.dist
- windmill

---

Error logs: `x86_64-linux`

python312Packages.psrpcore
<pre>      self.run()
    File &quot;/build/source/tests/test_integration_server.py&quot;, line 67, in run
      e = self.client.next_event()
          ^^^^^^^^^^^^^^^^^^^^^^^^
    File &quot;/build/source/tests/conftest.py&quot;, line 91, in next_event
      payload = self.next_payload()
                ^^^^^^^^^^^^^^^^^^^
    File &quot;/build/source/tests/conftest.py&quot;, line 79, in next_payload
      payload = self._incoming.get(timeout=60)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    File &quot;/nix/store/jd20rkmqmkfkcvk2wl2lmzz7acq4svlr-python3-3.12.12/lib/python3.12/queue.py&quot;, line 179, in get
      raise Empty
  _queue.Empty

    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_integration_server.py::test_stop_pipe - _queue.Empty
======= 1 failed, 628 passed, 2 skipped, 1 warning in 119.43s (0:01:59) ========</pre>

---
### `aarch64-linux`

  :white_check_mark: 18 packages built:

- atomic-operator
- atomic-operator.dist
- ilspycmd
- knowsmore
- knowsmore.dist
- netexec
- netexec.dist
- powershell
- powershell-editor-services
- python312Packages.psrpcore
- python312Packages.psrpcore.dist
- python312Packages.pypsrp
- python312Packages.pypsrp.dist
- python313Packages.psrpcore
- python313Packages.psrpcore.dist
- python313Packages.pypsrp
- python313Packages.pypsrp.dist
- windmill

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- ilspycmd
- powershell-editor-services

  :white_check_mark: 1 package built:

- powershell

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- ilspycmd
- powershell-editor-services

  :white_check_mark: 1 package built:

- powershell
