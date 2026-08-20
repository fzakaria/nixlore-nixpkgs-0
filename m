From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deepmerge: 2.1.0 -> 3.0
Date: Thu, 20 Aug 2026 14:10:17 +0000
Message-ID: <554704.c5357049258@nixpkgs.nixlore.dev>
In-Reply-To: <554704@nixpkgs.nixlore.dev>
References: <554704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554704#issuecomment-5357049258
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 554704`
Commit: `a312950240ae11cd508605f632ea0adbe79b9912`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tunnelgraf

  :x: 3 packages failed to build:

- python313Packages.spsdk
- python314Packages.spsdk
- seagoat

  :white_check_mark: 15 packages built:

- authentik
- errbot
- python313Packages.blebox-uniapi
- python313Packages.deepmerge
- python313Packages.llm-git
- python313Packages.pyipp
- python313Packages.sphinxcontrib-openapi
- python314Packages.blebox-uniapi
- python314Packages.deepmerge
- python314Packages.llm-git
- python314Packages.pyipp
- python314Packages.sphinxcontrib-openapi
- tests.home-assistant-components.blebox
- tests.home-assistant-components.ipp
- zensical

---

Error logs: `x86_64-linux`

python313Packages.spsdk
<pre>writing spsdk.egg-info/PKG-INFO
writing dependency_links to spsdk.egg-info/dependency_links.txt
writing entry points to spsdk.egg-info/entry_points.txt
writing requirements to spsdk.egg-info/requires.txt
writing top-level names to spsdk.egg-info/top_level.txt
writing manifest file &#x27;spsdk.egg-info/SOURCES.txt&#x27;
/nix/store/7nsmi3d74pcfkziag2kla36iiqnfj9qx-python3.13-vcs-versioning-1.1.1/lib/python3.13/site-packages/vcs_versioning/overrides.py:609: UserWarning: No GlobalOverrides context is active. Auto-creating one with SETUPTOOLS_SCM prefix for backwards compatibility. Consider using &#x27;with GlobalOverrides.from_env(&quot;YOUR_TOOL&quot;):&#x27; explicitly.
  return get_active_overrides().subprocess_timeout
[08/20/26 13:46:25] ERROR    listing git files failed - pretending    _git.py:37
                             there aren&#x27;t any
reading manifest file &#x27;spsdk.egg-info/SOURCES.txt&#x27;
reading manifest template &#x27;MANIFEST.in&#x27;
no previously-included directories found matching &#x27;.idea&#x27;
adding license file &#x27;LICENSE&#x27;
writing manifest file &#x27;spsdk.egg-info/SOURCES.txt&#x27;

ERROR Unmet dependencies (checked against /nix/store/f5bawl7z7w0qzimg659zg5qn7awmzww5-python3-3.13.15/bin/python3.13):
        setuptools_scm&lt;10
                wanted: &lt;10
                found: 10.0.5</pre>

python314Packages.spsdk
<pre>writing spsdk.egg-info/PKG-INFO
writing dependency_links to spsdk.egg-info/dependency_links.txt
writing entry points to spsdk.egg-info/entry_points.txt
writing requirements to spsdk.egg-info/requires.txt
writing top-level names to spsdk.egg-info/top_level.txt
writing manifest file &#x27;spsdk.egg-info/SOURCES.txt&#x27;
/nix/store/lvwfjvbfs9zcdfqgj5prr3f5m9v15jhf-python3.14-vcs-versioning-1.1.1/lib/python3.14/site-packages/vcs_versioning/overrides.py:609: UserWarning: No GlobalOverrides context is active. Auto-creating one with SETUPTOOLS_SCM prefix for backwards compatibility. Consider using &#x27;with GlobalOverrides.from_env(&quot;YOUR_TOOL&quot;):&#x27; explicitly.
  return get_active_overrides().subprocess_timeout
[08/20/26 13:46:22] ERROR    listing git files failed - pretending    _git.py:37
                             there aren&#x27;t any
reading manifest file &#x27;spsdk.egg-info/SOURCES.txt&#x27;
reading manifest template &#x27;MANIFEST.in&#x27;
no previously-included directories found matching &#x27;.idea&#x27;
adding license file &#x27;LICENSE&#x27;
writing manifest file &#x27;spsdk.egg-info/SOURCES.txt&#x27;

ERROR Unmet dependencies (checked against /nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python3.14):
        setuptools_scm&lt;10
                wanted: &lt;10
                found: 10.0.5</pre>

seagoat
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built seagoat-1.2.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/seagoat-1.2.0...OK
Repacking wheel as ./seagoat-1.2.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for seagoat-1.2.0-py3-none-any.whl
  - deepmerge&lt;3.0.0,&gt;=2.0.0 not satisfied by version 3.0</pre>
