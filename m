From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinx-inline-tabs: 2023.04.21 -> 2025.12.21.14
Date: Wed, 14 Jan 2026 17:09:03 +0000
Message-ID: <473839.c3750624393@nixpkgs.nixlore.dev>
In-Reply-To: <473839@nixpkgs.nixlore.dev>
References: <473839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473839#issuecomment-3750624393
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 473839`
Commit: `d71271410de6708bf7acab2ec04d4924f8c5d722`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.bugwarrior
- python314Packages.bugwarrior.dist

  :white_check_mark: 12 packages built:

- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo
- python313Packages.bugwarrior
- python313Packages.bugwarrior.dist
- python313Packages.sphinx-inline-tabs
- python313Packages.sphinx-inline-tabs.dist
- python314Packages.sphinx-inline-tabs
- python314Packages.sphinx-inline-tabs.dist
- sage
- sageWithDoc

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python314Packages.bugwarrior
- python314Packages.bugwarrior.dist
- sage
- sageWithDoc

  :white_check_mark: 10 packages built:

- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo
- python313Packages.bugwarrior
- python313Packages.bugwarrior.dist
- python313Packages.sphinx-inline-tabs
- python313Packages.sphinx-inline-tabs.dist
- python314Packages.sphinx-inline-tabs
- python314Packages.sphinx-inline-tabs.dist

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- python313Packages.bugwarrior
- python313Packages.bugwarrior.dist
- python314Packages.bugwarrior
- python314Packages.bugwarrior.dist

  :white_check_mark: 8 packages built:

- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo
- python313Packages.sphinx-inline-tabs
- python313Packages.sphinx-inline-tabs.dist
- python314Packages.sphinx-inline-tabs
- python314Packages.sphinx-inline-tabs.dist

---
### `aarch64-darwin`

  :x: 6 packages failed to build:

- python313Packages.bugwarrior
- python313Packages.bugwarrior.dist
- python314Packages.bugwarrior
- python314Packages.bugwarrior.dist
- sage
- sageWithDoc

  :white_check_mark: 8 packages built:

- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo
- python313Packages.sphinx-inline-tabs
- python313Packages.sphinx-inline-tabs.dist
- python314Packages.sphinx-inline-tabs
- python314Packages.sphinx-inline-tabs.dist

---

Error logs: `x86_64-darwin`

python313Packages.bugwarrior
<pre>tests/test_command.py::TestPull::test_legacy_cli
tests/test_command.py::TestPull::test_success
tests/test_db.py::TestSynchronize::test_synchronize
  /nix/store/9xfnw9qnk793kk9zr1nmy5dnwa3q8m7q-python3.13-taskw-2.0.0/lib/python3.13/site-packages/taskw/warrior.py:685: DeprecationWarning: distutils Version classes are deprecated. Use packaging.version instead.
    if self.get_version() &lt; LooseVersion(&#x27;2.4&#x27;):

tests/test_command.py::TestPull::test_legacy_cli
tests/test_command.py::TestPull::test_success
tests/test_db.py::TestSynchronize::test_synchronize
  /nix/store/9xfnw9qnk793kk9zr1nmy5dnwa3q8m7q-python3.13-taskw-2.0.0/lib/python3.13/site-packages/taskw/warrior.py:700: DeprecationWarning: distutils Version classes are deprecated. Use packaging.version instead.
    if self.get_version() &gt;= LooseVersion(&#x27;2.4&#x27;):

tests/test_docs.py::ReadmeTest::test_service_list
  /nix/var/nix/builds/nix-14360-2670196622/source/tests/test_docs.py:36: PendingDeprecationWarning: nodes.Node.traverse() is obsoleted by Node.findall().
    service_list_search = readme_document.traverse(condition=is_services)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_command.py::TestPull::test_partial_failure_database_integrity - AssertionError: &#x27;Adding 2 tasks&#x27; not found in [&#x27;Deprecation Warning: `cli p...
= 1 failed, 214 passed, 2 skipped, 18 deselected, 143 warnings, 6 subtests passed in 41.91s =</pre>

---

Error logs: `aarch64-darwin`

python313Packages.bugwarrior
<pre>tests/test_command.py::TestPull::test_legacy_cli
tests/test_command.py::TestPull::test_success
tests/test_db.py::TestSynchronize::test_synchronize
  /nix/store/l802r6ah5837hs17bgk7kanfbkgq5ji7-python3.13-taskw-2.0.0/lib/python3.13/site-packages/taskw/warrior.py:685: DeprecationWarning: distutils Version classes are deprecated. Use packaging.version instead.
    if self.get_version() &lt; LooseVersion(&#x27;2.4&#x27;):

tests/test_command.py::TestPull::test_legacy_cli
tests/test_command.py::TestPull::test_success
tests/test_db.py::TestSynchronize::test_synchronize
  /nix/store/l802r6ah5837hs17bgk7kanfbkgq5ji7-python3.13-taskw-2.0.0/lib/python3.13/site-packages/taskw/warrior.py:700: DeprecationWarning: distutils Version classes are deprecated. Use packaging.version instead.
    if self.get_version() &gt;= LooseVersion(&#x27;2.4&#x27;):

tests/test_docs.py::ReadmeTest::test_service_list
  /nix/var/nix/builds/nix-18464-2467957403/source/tests/test_docs.py:36: PendingDeprecationWarning: nodes.Node.traverse() is obsoleted by Node.findall().
    service_list_search = readme_document.traverse(condition=is_services)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_command.py::TestPull::test_partial_failure_database_integrity - AssertionError: &#x27;Adding 2 tasks&#x27; not found in [&#x27;Deprecation Warning: `cli p...
= 1 failed, 214 passed, 2 skipped, 18 deselected, 143 warnings, 6 subtests passed in 20.43s =</pre>
