From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.snakemake-interface-report-plugins: 1.3.0 -> 2.0.1
Date: Sun, 05 Jul 2026 19:00:26 +0000
Message-ID: <499533.c4887237681@nixpkgs.nixlore.dev>
In-Reply-To: <499533@nixpkgs.nixlore.dev>
References: <499533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499533#issuecomment-4887237681
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 499533`
Commit: `3d095d5602af02fb7592b95d72216297d305e8d0`

---
### `x86_64-linux`

  :x: 7 packages failed to build:

- snakemake (python313Packages.snakemake)
- python313Packages.snakemake-executor-plugin-cluster-generic
- python313Packages.snakemake-logger-plugin-rich
- python313Packages.snakemake-storage-plugin-fs
- python313Packages.snakemake-storage-plugin-http
- python313Packages.snakemake-storage-plugin-s3
- python313Packages.snakemake-storage-plugin-xrootd

  :white_check_mark: 2 packages built:

- python313Packages.snakemake-interface-report-plugins
- python314Packages.snakemake-interface-report-plugins

---
### `aarch64-linux`

  :x: 7 packages failed to build:

- snakemake (python313Packages.snakemake)
- python313Packages.snakemake-executor-plugin-cluster-generic
- python313Packages.snakemake-logger-plugin-rich
- python313Packages.snakemake-storage-plugin-fs
- python313Packages.snakemake-storage-plugin-http
- python313Packages.snakemake-storage-plugin-s3
- python313Packages.snakemake-storage-plugin-xrootd

  :white_check_mark: 2 packages built:

- python313Packages.snakemake-interface-report-plugins
- python314Packages.snakemake-interface-report-plugins

---
### `aarch64-darwin`

  :x: 6 packages failed to build:

- snakemake (python313Packages.snakemake)
- python313Packages.snakemake-executor-plugin-cluster-generic
- python313Packages.snakemake-logger-plugin-rich
- python313Packages.snakemake-storage-plugin-fs
- python313Packages.snakemake-storage-plugin-http
- python313Packages.snakemake-storage-plugin-s3

  :white_check_mark: 2 packages built:

- python313Packages.snakemake-interface-report-plugins
- python314Packages.snakemake-interface-report-plugins

---

snakemake
<pre>adding &#x27;snakemake/unit_tests/templates/ruletest.py.jinja2&#x27;
adding &#x27;snakemake-9.23.1.dist-info/licenses/LICENSE.md&#x27;
adding &#x27;snakemake-9.23.1.dist-info/METADATA&#x27;
adding &#x27;snakemake-9.23.1.dist-info/WHEEL&#x27;
adding &#x27;snakemake-9.23.1.dist-info/entry_points.txt&#x27;
adding &#x27;snakemake-9.23.1.dist-info/top_level.txt&#x27;
adding &#x27;snakemake-9.23.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built snakemake-9.23.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/snakemake-9.23.1...OK
Repacking wheel as ./snakemake-9.23.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for snakemake-9.23.1-py3-none-any.whl
  - snakemake-interface-report-plugins&lt;2.0.0,&gt;=1.2.0 not satisfied by version 2.0.1</pre>

---

snakemake
<pre>adding &#x27;snakemake/unit_tests/templates/ruletest.py.jinja2&#x27;
adding &#x27;snakemake-9.23.1.dist-info/licenses/LICENSE.md&#x27;
adding &#x27;snakemake-9.23.1.dist-info/METADATA&#x27;
adding &#x27;snakemake-9.23.1.dist-info/WHEEL&#x27;
adding &#x27;snakemake-9.23.1.dist-info/entry_points.txt&#x27;
adding &#x27;snakemake-9.23.1.dist-info/top_level.txt&#x27;
adding &#x27;snakemake-9.23.1.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built snakemake-9.23.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/snakemake-9.23.1...OK
Repacking wheel as ./snakemake-9.23.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonRuntimeDepsCheckHook&quot;}
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for snakemake-9.23.1-py3-none-any.whl
  - snakemake-interface-report-plugins&lt;2.0.0,&gt;=1.2.0 not satisfied by version 2.0.1</pre>

---

snakemake
<pre>adding &#x27;snakemake/unit_tests/templates/ruletest.py.jinja2&#x27;
adding &#x27;snakemake-9.23.1.dist-info/licenses/LICENSE.md&#x27;
adding &#x27;snakemake-9.23.1.dist-info/METADATA&#x27;
adding &#x27;snakemake-9.23.1.dist-info/WHEEL&#x27;
adding &#x27;snakemake-9.23.1.dist-info/entry_points.txt&#x27;
adding &#x27;snakemake-9.23.1.dist-info/top_level.txt&#x27;
adding &#x27;snakemake-9.23.1.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built snakemake-9.23.1-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-747-2535297725/source/dist /nix/var/nix/builds/nix-747-2535297725/source
Unpacking to: unpacked/snakemake-9.23.1...OK
Repacking wheel as ./snakemake-9.23.1-py3-none-any.whl...OK
/nix/var/nix/builds/nix-747-2535297725/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonRuntimeDepsCheckHook&quot;}
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for snakemake-9.23.1-py3-none-any.whl
  - snakemake-interface-report-plugins&lt;2.0.0,&gt;=1.2.0 not satisfied by version 2.0.1</pre>
