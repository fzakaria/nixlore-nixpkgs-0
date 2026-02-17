From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devpi-server: 6.15.0 -> 6.17.0
Date: Tue, 17 Feb 2026 22:28:26 +0000
Message-ID: <469865.c3917403846@nixpkgs.nixlore.dev>
In-Reply-To: <469865@nixpkgs.nixlore.dev>
References: <469865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469865#issuecomment-3917403846
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#469865](https://github.com/NixOS/nixpkgs/pull/469865)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 469865`
Commit: [`136b006793f629b8ca36d7f81f010629acb50693`](https://github.com/NixOS/nixpkgs/commit/136b006793f629b8ca36d7f81f010629acb50693) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/136b006793f629b8ca36d7f81f010629acb50693..pull/469865/head))
Merge: [`a23d238e374e07332de08aad022febb15b9243bb`](https://github.com/NixOS/nixpkgs/commit/a23d238e374e07332de08aad022febb15b9243bb)

Logs: https://github.com/mana-byte/nixpkgs-review-gha/actions/runs/22114651103

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.devpi-ldap
- python314Packages.devpi-ldap.dist

  :white_check_mark: 6 packages built:

- devpi-client
- devpi-client.dist
- devpi-server
- devpi-server.dist
- python313Packages.devpi-ldap
- python313Packages.devpi-ldap.dist

---

Error logs: `x86_64-linux`

python314Packages.devpi-ldap
<pre>running install_scripts
creating build/bdist.linux-x86_64/wheel/devpi_ldap-2.1.1.dist-info/WHEEL
creating &#x27;/build/source/dist/.tmp-if9f14_h/devpi_ldap-2.1.1-py2.py3-none-any.whl&#x27; and adding &#x27;build/bdist.linux-x86_64/wheel&#x27; to it
adding &#x27;devpi-ldap.py&#x27;
adding &#x27;devpi_ldap/__init__.py&#x27;
adding &#x27;devpi_ldap/main.py&#x27;
adding &#x27;devpi_ldap-2.1.1.dist-info/METADATA&#x27;
adding &#x27;devpi_ldap-2.1.1.dist-info/WHEEL&#x27;
adding &#x27;devpi_ldap-2.1.1.dist-info/entry_points.txt&#x27;
adding &#x27;devpi_ldap-2.1.1.dist-info/top_level.txt&#x27;
adding &#x27;devpi_ldap-2.1.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built devpi_ldap-2.1.1-py2.py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for devpi_ldap-2.1.1-py2.py3-none-any.whl
  - devpi-server not installed</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.devpi-ldap
- python314Packages.devpi-ldap.dist

  :white_check_mark: 6 packages built:

- devpi-client
- devpi-client.dist
- devpi-server
- devpi-server.dist
- python313Packages.devpi-ldap
- python313Packages.devpi-ldap.dist

---

Error logs: `aarch64-linux`

python314Packages.devpi-ldap
<pre>running install_scripts
creating build/bdist.linux-aarch64/wheel/devpi_ldap-2.1.1.dist-info/WHEEL
creating &#x27;/build/source/dist/.tmp-8isp3165/devpi_ldap-2.1.1-py2.py3-none-any.whl&#x27; and adding &#x27;build/bdist.linux-aarch64/wheel&#x27; to it
adding &#x27;devpi-ldap.py&#x27;
adding &#x27;devpi_ldap/__init__.py&#x27;
adding &#x27;devpi_ldap/main.py&#x27;
adding &#x27;devpi_ldap-2.1.1.dist-info/METADATA&#x27;
adding &#x27;devpi_ldap-2.1.1.dist-info/WHEEL&#x27;
adding &#x27;devpi_ldap-2.1.1.dist-info/entry_points.txt&#x27;
adding &#x27;devpi_ldap-2.1.1.dist-info/top_level.txt&#x27;
adding &#x27;devpi_ldap-2.1.1.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built devpi_ldap-2.1.1-py2.py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for devpi_ldap-2.1.1-py2.py3-none-any.whl
  - devpi-server not installed</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python314Packages.devpi-ldap
- python314Packages.devpi-ldap.dist

  :white_check_mark: 6 packages built:

- devpi-client
- devpi-client.dist
- devpi-server
- devpi-server.dist
- python313Packages.devpi-ldap
- python313Packages.devpi-ldap.dist

---

Error logs: `x86_64-darwin`

python314Packages.devpi-ldap
<pre>running install_scripts
creating build/bdist.macosx-14.0-x86_64/wheel/devpi_ldap-2.1.1.dist-info/WHEEL
creating &#x27;/nix/build/nix-5436-1766979623/source/dist/.tmp-84ennadt/devpi_ldap-2.1.1-py2.py3-none-any.whl&#x27; and adding &#x27;build/bdist.macosx-14.0-x86_64/wheel&#x27; to it
adding &#x27;devpi-ldap.py&#x27;
adding &#x27;devpi_ldap/__init__.py&#x27;
adding &#x27;devpi_ldap/main.py&#x27;
adding &#x27;devpi_ldap-2.1.1.dist-info/METADATA&#x27;
adding &#x27;devpi_ldap-2.1.1.dist-info/WHEEL&#x27;
adding &#x27;devpi_ldap-2.1.1.dist-info/entry_points.txt&#x27;
adding &#x27;devpi_ldap-2.1.1.dist-info/top_level.txt&#x27;
adding &#x27;devpi_ldap-2.1.1.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-x86_64/wheel
Successfully built devpi_ldap-2.1.1-py2.py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for devpi_ldap-2.1.1-py2.py3-none-any.whl
  - devpi-server not installed</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python314Packages.devpi-ldap
- python314Packages.devpi-ldap.dist

  :white_check_mark: 6 packages built:

- devpi-client
- devpi-client.dist
- devpi-server
- devpi-server.dist
- python313Packages.devpi-ldap
- python313Packages.devpi-ldap.dist

---

Error logs: `aarch64-darwin`

python314Packages.devpi-ldap
<pre>running install_scripts
creating build/bdist.macosx-14.0-arm64/wheel/devpi_ldap-2.1.1.dist-info/WHEEL
creating &#x27;/nix/build/nix-6175-2749231187/source/dist/.tmp-irup9owk/devpi_ldap-2.1.1-py2.py3-none-any.whl&#x27; and adding &#x27;build/bdist.macosx-14.0-arm64/wheel&#x27; to it
adding &#x27;devpi-ldap.py&#x27;
adding &#x27;devpi_ldap/__init__.py&#x27;
adding &#x27;devpi_ldap/main.py&#x27;
adding &#x27;devpi_ldap-2.1.1.dist-info/METADATA&#x27;
adding &#x27;devpi_ldap-2.1.1.dist-info/WHEEL&#x27;
adding &#x27;devpi_ldap-2.1.1.dist-info/entry_points.txt&#x27;
adding &#x27;devpi_ldap-2.1.1.dist-info/top_level.txt&#x27;
adding &#x27;devpi_ldap-2.1.1.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built devpi_ldap-2.1.1-py2.py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for devpi_ldap-2.1.1-py2.py3-none-any.whl
  - devpi-server not installed</pre>

EDIT: the error only happens on python314: `devpi-server not installed`
R: This is with `finalAttrs` pattern, [This](https://github.com/NixOS/nixpkgs/pull/469865#issuecomment-3917022127) is without
