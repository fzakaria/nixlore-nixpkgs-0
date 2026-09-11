From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.configobj: migrate to pyproject
Date: Fri, 11 Sep 2026 07:59:56 +0000
Message-ID: <561578.c5631320082@nixpkgs.nixlore.dev>
In-Reply-To: <561578@nixpkgs.nixlore.dev>
References: <561578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561578#issuecomment-5631320082
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 561578`
Commit: `2ef44f8aa4e0823ebbfcebc3c9d4e67c04b780f1`

---
### `x86_64-linux`

  ⏩ 6 packages marked as broken and skipped:

- python313Packages.certbot-dns-cloudflare
- python313Packages.chipwhisperer
- python314Packages.certbot-dns-cloudflare
- python314Packages.chipwhisperer
- python314Packages.dvc-gdrive
- python313Packages.dvc-gdrive

  ❌ 6 packages failed to build:

- devpi-client
- lbdb
- python313Packages.check-manifest
- python314Packages.check-manifest
- python313Packages.silver-platter
- python314Packages.silver-platter

  ✅ 91 packages built:

- litecli
- iredis
- gogh
- certbot
- khard
- cloud-init
- mktxp
- ansible-doctor
- khal
- nix-prefetch-bzr
- pubs
- pgcli
- mopidy-mopify (mopidyPackages.mopidy-mopify)
- puddletag
- dvc
- alot
- mopidy-iris (mopidyPackages.mopidy-iris)
- mycli
- azure-cli-extensions.rdbms-connect
- python313Packages.certbot
- python313Packages.certbot-dns-wedos
- python313Packages.certbot-nginx
- breezy
- hydra
- nix-prefetch-scripts
- pysolfc
- python313Packages.cli-helpers
- python313Packages.configobj
- python313Packages.certbot-dns-rfc2136
- python313Packages.certbot-dns-route53
- dvc-with-remotes
- cabal2nix
- python313Packages.breezy
- python313Packages.certbot-dns-inwx
- luarocks-packages-updater
- python313Packages.everett
- python313Packages.apptools
- python313Packages.certbot-dns-google
- certbot-full
- nix-update-source
- python314Packages.certbot
- python313Packages.certbot-dns-ovh
- python313Packages.litecli
- python314Packages.certbot-dns-inwx
- python314Packages.certbot-dns-rfc2136
- python314Packages.certbot-dns-google
- python314Packages.certbot-dns-wedos
- python314Packages.certbot-nginx
- python314Packages.certbot-dns-route53
- python314Packages.cli-helpers
- python314Packages.apptools
- python314Packages.configobj
- python314Packages.certbot-dns-ovh
- python314Packages.dvc
- flatpak-builder
- python313Packages.dynaconf
- python314Packages.comet-ml
- python314Packages.everett
- python314Packages.litecli
- python314Packages.dvc-hdfs
- python313Packages.envisage
- python314Packages.dynaconf
- python313Packages.pgspecial
- python314Packages.pgspecial
- databricks-sql-cli
- python314Packages.pgcli
- terminator
- python313Packages.comet-ml
- python313Packages.pgcli
- silver-platter
- sabnzbd
- python314Packages.envisage
- variety
- mediagoblin
- tests.pkgs-lib.formats
- python314Packages.dvclive
- vcs2l
- tribler
- python314Packages.cometx
- python313Packages.dvclive
- python313Packages.dvc
- tests.pkgs-lib.formats-tests
- python313Packages.dvc-hdfs
- python314Packages.mmcv
- python313Packages.cometx
- python314Packages.breezy
- python313Packages.mmengine
- python313Packages.mayavi
- python314Packages.mmengine
- python314Packages.mayavi
- python313Packages.mmcv

---

Error logs: `x86_64-linux`

python313Packages.check-manifest
<pre>tests.py:818: AssertionError
=========================== short test summary info ============================
FAILED tests.py::Tests::test_get_ignore_from_manifest - AssertionError: Ignor[19 chars]command.egg_info._NormalizedMatcher object a...
FAILED tests.py::Tests::test_get_ignore_from_manifest_lines - AssertionError: Ignor[19 chars]command.egg_info._NormalizedMatcher object a...
FAILED tests.py::Tests::test_get_ignore_from_manifest_warnings - AssertionError: Ignor[19 chars]command.egg_info._NormalizedMatcher object a...
FAILED tests.py::TestConfiguration::test_read_config_no_config - AssertionError: Ignor[71 chars]f558b070&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestConfiguration::test_read_manifest - AssertionError: Ignor[71 chars]f558bbb0&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestConfiguration::test_read_pyproject_config_extra_ignores - AssertionError: Ignor[71 chars]f566c050&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestConfiguration::test_read_pyproject_config_ignore_bad_ideas - AssertionError: Ignor[72 chars]566d180&gt;, &lt;setuptools.command.egg_info._Norm...
FAILED tests.py::TestConfiguration::test_read_pyproject_config_no_option - AssertionError: Ignor[71 chars]f566d360&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestConfiguration::test_read_pyproject_config_no_section - AssertionError: Ignor[70 chars]ff566df90&gt;, &lt;setuptools.command.egg_info._No...
FAILED tests.py::TestConfiguration::test_read_pyproject_config_override_ignores - AssertionError: Ignor[71 chars]f558bde0&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestConfiguration::test_read_setup_config_extra_ignores - AssertionError: Ignor[68 chars]ffff558bfc0&gt;, &lt;setuptools.command.egg_info._...
FAILED tests.py::TestConfiguration::test_read_setup_config_ignore_bad_ideas - AssertionError: Ignor[71 chars]f566f160&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestConfiguration::test_read_setup_config_no_option - AssertionError: Ignor[70 chars]ff54b9950&gt;, &lt;setuptools.command.egg_info._No...
FAILED tests.py::TestConfiguration::test_read_setup_config_no_section - AssertionError: Ignor[71 chars]f54ac6e0&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestConfiguration::test_read_setup_config_override_ignores - AssertionError: Ignor[71 chars]f566f2f0&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestMain::test_extra_ignore_args - AssertionError: Ignor[71 chars]f54b9540&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestMain::test_ignore_bad_ideas_args - AssertionError: Ignor[71 chars]f53546e0&gt;, &lt;setuptools.command.egg_info._Nor...
========== 17 failed, 111 passed, 20 skipped, 1 deselected in 45.39s ===========</pre>

python314Packages.check-manifest
<pre>tests.py:818: AssertionError
=========================== short test summary info ============================
FAILED tests.py::Tests::test_get_ignore_from_manifest - AssertionError: Ignor[19 chars]command.egg_info._NormalizedMatcher object a...
FAILED tests.py::Tests::test_get_ignore_from_manifest_lines - AssertionError: Ignor[19 chars]command.egg_info._NormalizedMatcher object a...
FAILED tests.py::Tests::test_get_ignore_from_manifest_warnings - AssertionError: Ignor[19 chars]command.egg_info._NormalizedMatcher object a...
FAILED tests.py::TestConfiguration::test_read_config_no_config - AssertionError: Ignor[70 chars]ff4e78f50&gt;, &lt;setuptools.command.egg_info._No...
FAILED tests.py::TestConfiguration::test_read_manifest - AssertionError: Ignor[72 chars]4e27610&gt;, &lt;setuptools.command.egg_info._Norm...
FAILED tests.py::TestConfiguration::test_read_pyproject_config_extra_ignores - AssertionError: Ignor[71 chars]f4e7a300&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestConfiguration::test_read_pyproject_config_ignore_bad_ideas - AssertionError: Ignor[71 chars]f4e7b480&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestConfiguration::test_read_pyproject_config_no_option - AssertionError: Ignor[71 chars]f4e7b930&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestConfiguration::test_read_pyproject_config_no_section - AssertionError: Ignor[69 chars]fff4e27d40&gt;, &lt;setuptools.command.egg_info._N...
FAILED tests.py::TestConfiguration::test_read_pyproject_config_override_ignores - AssertionError: Ignor[71 chars]f4edab20&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestConfiguration::test_read_setup_config_extra_ignores - AssertionError: Ignor[70 chars]ff4edb2f0&gt;, &lt;setuptools.command.egg_info._No...
FAILED tests.py::TestConfiguration::test_read_setup_config_ignore_bad_ideas - AssertionError: Ignor[71 chars]f4ed8dc0&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestConfiguration::test_read_setup_config_no_option - AssertionError: Ignor[71 chars]f4ed9090&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestConfiguration::test_read_setup_config_no_section - AssertionError: Ignor[70 chars]ff4ed5810&gt;, &lt;setuptools.command.egg_info._No...
FAILED tests.py::TestConfiguration::test_read_setup_config_override_ignores - AssertionError: Ignor[71 chars]f4ed79d0&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestMain::test_extra_ignore_args - AssertionError: Ignor[71 chars]f4ed4b40&gt;, &lt;setuptools.command.egg_info._Nor...
FAILED tests.py::TestMain::test_ignore_bad_ideas_args - AssertionError: Ignor[71 chars]f4ed52c0&gt;, &lt;setuptools.command.egg_info._Nor...
========== 17 failed, 111 passed, 20 skipped, 1 deselected in 45.96s ===========</pre>

python313Packages.silver-platter
<pre>patching script interpreter paths in /nix/store/fn88pgqh2qflxcrf1w0789zisass7zzn-python3.13-silver-platter-0.8.4-dist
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
Check whether the following modules can be imported: silver_platter
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;silver-platter&#x27; derivation has version &#x27;0.8.4&#x27; but .dist-info/METADATA specifies version &#x27;0.5.48&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

python314Packages.silver-platter
<pre>patching script interpreter paths in /nix/store/8s2awh0q2h9fbsgsx06iim3h9g54njxg-python3.14-silver-platter-0.8.4-dist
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
Check whether the following modules can be imported: silver_platter
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;silver-platter&#x27; derivation has version &#x27;0.8.4&#x27; but .dist-info/METADATA specifies version &#x27;0.5.48&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>
