From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.utitools: init at 0.4.0; python313Packages.osxphotos: 0.72.1 -> 0.72.3, fix build
Date: Sun, 19 Oct 2025 12:23:31 +0000
Message-ID: <441280.c3419626043@nixpkgs.nixlore.dev>
In-Reply-To: <441280@nixpkgs.nixlore.dev>
References: <441280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441280#issuecomment-3419626043
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 441280`
Commit: [`e6ebe788f741a6dc00d65088a2dac877f35d65d7`](https://github.com/NixOS/nixpkgs/commit/e6ebe788f741a6dc00d65088a2dac877f35d65d7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e6ebe788f741a6dc00d65088a2dac877f35d65d7..pull/441280/head))
Merge: [`d55de2bf953a26ef2e02c2876267748a84bf4cf4`](https://github.com/NixOS/nixpkgs/commit/d55de2bf953a26ef2e02c2876267748a84bf4cf4)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/18630258313

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python312Packages.osxphotos
- python312Packages.osxphotos.dist
- python312Packages.utitools
- python312Packages.utitools.dist
- python313Packages.osxphotos
- python313Packages.osxphotos.dist
- python313Packages.utitools
- python313Packages.utitools.dist

  :white_check_mark: 1 package built:

- tests.pkgs-lib

---

Error logs: `x86_64-linux`

python312Packages.utitools
<pre>    if requirement.marker and not requirement.marker.evaluate():
                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/9817x9vdn37sczqvdysqbdrjcp93s3v3-python3.12-packaging-25.0/lib/python3.12/site-packages/packaging/markers.py&quot;, line 347, in evaluate
    return _evaluate_markers(
           ^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/9817x9vdn37sczqvdysqbdrjcp93s3v3-python3.12-packaging-25.0/lib/python3.12/site-packages/packaging/markers.py&quot;, line 239, in _evaluate_markers
    groups[-1].append(_eval_op(lhs_value, op, rhs_value))
                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/9817x9vdn37sczqvdysqbdrjcp93s3v3-python3.12-packaging-25.0/lib/python3.12/site-packages/packaging/markers.py&quot;, line 187, in _eval_op
    return spec.contains(lhs, prereleases=True)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/9817x9vdn37sczqvdysqbdrjcp93s3v3-python3.12-packaging-25.0/lib/python3.12/site-packages/packaging/specifiers.py&quot;, line 552, in contains
    normalized_item = _coerce_version(item)
                      ^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/9817x9vdn37sczqvdysqbdrjcp93s3v3-python3.12-packaging-25.0/lib/python3.12/site-packages/packaging/specifiers.py&quot;, line 28, in _coerce_version
    version = Version(version)
              ^^^^^^^^^^^^^^^^
  File &quot;/nix/store/9817x9vdn37sczqvdysqbdrjcp93s3v3-python3.12-packaging-25.0/lib/python3.12/site-packages/packaging/version.py&quot;, line 202, in __init__
    raise InvalidVersion(f&quot;Invalid version: {version!r}&quot;)
packaging.version.InvalidVersion: Invalid version: &#x27;6.14.0-1012-azure&#x27;</pre>

python313Packages.utitools
<pre>  File &quot;/nix/store/3fqlfqqb53qif2b17005n2qvkjq5d8v8-python-runtime-deps-check-hook.py&quot;, line 69, in test_requirement
    if requirement.marker and not requirement.marker.evaluate():
                                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/x635c3y6fmb1796yrkqgvn6bh5887vva-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/markers.py&quot;, line 347, in evaluate
    return _evaluate_markers(
        self._markers, _repair_python_full_version(current_environment)
    )
  File &quot;/nix/store/x635c3y6fmb1796yrkqgvn6bh5887vva-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/markers.py&quot;, line 239, in _evaluate_markers
    groups[-1].append(_eval_op(lhs_value, op, rhs_value))
                      ~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/x635c3y6fmb1796yrkqgvn6bh5887vva-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/markers.py&quot;, line 187, in _eval_op
    return spec.contains(lhs, prereleases=True)
           ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/x635c3y6fmb1796yrkqgvn6bh5887vva-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/specifiers.py&quot;, line 552, in contains
    normalized_item = _coerce_version(item)
  File &quot;/nix/store/x635c3y6fmb1796yrkqgvn6bh5887vva-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/specifiers.py&quot;, line 28, in _coerce_version
    version = Version(version)
  File &quot;/nix/store/x635c3y6fmb1796yrkqgvn6bh5887vva-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/version.py&quot;, line 202, in __init__
    raise InvalidVersion(f&quot;Invalid version: {version!r}&quot;)
packaging.version.InvalidVersion: Invalid version: &#x27;6.14.0-1012-azure&#x27;</pre>

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- python312Packages.osxphotos
- python312Packages.osxphotos.dist
- python312Packages.utitools
- python312Packages.utitools.dist
- python313Packages.osxphotos
- python313Packages.osxphotos.dist
- python313Packages.utitools
- python313Packages.utitools.dist

  :white_check_mark: 1 package built:

- tests.pkgs-lib

---

Error logs: `aarch64-linux`

python312Packages.utitools
<pre>    if requirement.marker and not requirement.marker.evaluate():
                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/63h4qzw5lfnkim4bsjfw1v42mm8hjfvi-python3.12-packaging-25.0/lib/python3.12/site-packages/packaging/markers.py&quot;, line 347, in evaluate
    return _evaluate_markers(
           ^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/63h4qzw5lfnkim4bsjfw1v42mm8hjfvi-python3.12-packaging-25.0/lib/python3.12/site-packages/packaging/markers.py&quot;, line 239, in _evaluate_markers
    groups[-1].append(_eval_op(lhs_value, op, rhs_value))
                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/63h4qzw5lfnkim4bsjfw1v42mm8hjfvi-python3.12-packaging-25.0/lib/python3.12/site-packages/packaging/markers.py&quot;, line 187, in _eval_op
    return spec.contains(lhs, prereleases=True)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/63h4qzw5lfnkim4bsjfw1v42mm8hjfvi-python3.12-packaging-25.0/lib/python3.12/site-packages/packaging/specifiers.py&quot;, line 552, in contains
    normalized_item = _coerce_version(item)
                      ^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/63h4qzw5lfnkim4bsjfw1v42mm8hjfvi-python3.12-packaging-25.0/lib/python3.12/site-packages/packaging/specifiers.py&quot;, line 28, in _coerce_version
    version = Version(version)
              ^^^^^^^^^^^^^^^^
  File &quot;/nix/store/63h4qzw5lfnkim4bsjfw1v42mm8hjfvi-python3.12-packaging-25.0/lib/python3.12/site-packages/packaging/version.py&quot;, line 202, in __init__
    raise InvalidVersion(f&quot;Invalid version: {version!r}&quot;)
packaging.version.InvalidVersion: Invalid version: &#x27;6.11.0-1018-azure&#x27;</pre>

python313Packages.utitools
<pre>  File &quot;/nix/store/3fqlfqqb53qif2b17005n2qvkjq5d8v8-python-runtime-deps-check-hook.py&quot;, line 69, in test_requirement
    if requirement.marker and not requirement.marker.evaluate():
                                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/bna21bw7g35i1pxwjy3fx39qkar3kp6x-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/markers.py&quot;, line 347, in evaluate
    return _evaluate_markers(
        self._markers, _repair_python_full_version(current_environment)
    )
  File &quot;/nix/store/bna21bw7g35i1pxwjy3fx39qkar3kp6x-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/markers.py&quot;, line 239, in _evaluate_markers
    groups[-1].append(_eval_op(lhs_value, op, rhs_value))
                      ~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/bna21bw7g35i1pxwjy3fx39qkar3kp6x-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/markers.py&quot;, line 187, in _eval_op
    return spec.contains(lhs, prereleases=True)
           ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/bna21bw7g35i1pxwjy3fx39qkar3kp6x-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/specifiers.py&quot;, line 552, in contains
    normalized_item = _coerce_version(item)
  File &quot;/nix/store/bna21bw7g35i1pxwjy3fx39qkar3kp6x-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/specifiers.py&quot;, line 28, in _coerce_version
    version = Version(version)
  File &quot;/nix/store/bna21bw7g35i1pxwjy3fx39qkar3kp6x-python3.13-packaging-25.0/lib/python3.13/site-packages/packaging/version.py&quot;, line 202, in __init__
    raise InvalidVersion(f&quot;Invalid version: {version!r}&quot;)
packaging.version.InvalidVersion: Invalid version: &#x27;6.11.0-1018-azure&#x27;</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.utitools
- python312Packages.utitools.dist
- python313Packages.utitools
- python313Packages.utitools.dist

  :white_check_mark: 1 package built:

- tests.pkgs-lib

---

Error logs: `x86_64-darwin`

python312Packages.utitools
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built utitools-0.4.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for utitools-0.4.0-py3-none-any.whl
  - pyobjc-framework-coreservices not installed
  - pyobjc-framework-uniformtypeidentifiers not installed</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.utitools
- python312Packages.utitools.dist
- python313Packages.utitools
- python313Packages.utitools.dist

  :white_check_mark: 1 package built:

- tests.pkgs-lib

---

Error logs: `aarch64-darwin`

python312Packages.utitools
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built utitools-0.4.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for utitools-0.4.0-py3-none-any.whl
  - pyobjc-framework-coreservices not installed
  - pyobjc-framework-uniformtypeidentifiers not installed</pre>
