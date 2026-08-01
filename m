From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ansible: 14.1.0 -> 14.2.0
Date: Sat, 01 Aug 2026 21:40:55 +0000
Message-ID: <542665.c5153572060@nixpkgs.nixlore.dev>
In-Reply-To: <542665@nixpkgs.nixlore.dev>
References: <542665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542665#issuecomment-5153572060
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 542665`
Commit: `03fdd7b0557f03609f9d5e269460231912c5d7ed`

---
### `x86_64-linux`

  :x: 7 packages failed to build:

- bbot
- btcli
- python313Packages.bittensor
- python313Packages.bittensor-cli
- python314Packages.bittensor
- python314Packages.bittensor-cli
- scap-security-guide

  :white_check_mark: 30 packages built:

- ansible
- ansible-doctor
- ansible-lint
- ansible-navigator
- molecule
- pyinfra
- python313Packages.ansible
- python313Packages.ansible-compat
- python313Packages.ansible-core
- python313Packages.ansible-kernel
- python313Packages.ansible-runner
- python313Packages.ansible-vault
- python313Packages.bittensor-wallet
- python313Packages.dynaconf
- python313Packages.molecule
- python313Packages.pyinfra
- python313Packages.pytest-ansible
- python313Packages.pytest-testinfra
- python314Packages.ansible
- python314Packages.ansible-compat
- python314Packages.ansible-core
- python314Packages.ansible-kernel
- python314Packages.ansible-runner
- python314Packages.ansible-vault
- python314Packages.bittensor-wallet
- python314Packages.dynaconf
- python314Packages.molecule
- python314Packages.pyinfra
- python314Packages.pytest-ansible
- python314Packages.pytest-testinfra

---

Error logs: `x86_64-linux`

bbot
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting POETRY_DYNAMIC_VERSIONING_BYPASS to 2.8.6
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built bbot-2.8.6-py3-none-any.whl
Finished creating a wheel...
/build/bbot-2.8.6/dist /build/bbot-2.8.6
Unpacking to: unpacked/bbot-2.8.6...OK
Repacking wheel as ./bbot-2.8.6-py3-none-any.whl...OK
/build/bbot-2.8.6
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for bbot-2.8.6-py3-none-any.whl
  - cachetools&lt;7.0.0,&gt;=5.3.2 not satisfied by version 7.1.4</pre>

btcli
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built bittensor_cli-9.23.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/bittensor_cli-9.23.1...OK
Repacking wheel as ./bittensor_cli-9.23.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for bittensor_cli-9.23.1-py3-none-any.whl
  - cyscale==0.5.0 not satisfied by version 0.7.0</pre>

python313Packages.bittensor
<pre>adding &#x27;bittensor/utils/registration/torch_utils.py&#x27;
adding &#x27;bittensor-10.5.0.data/scripts/certifi.sh&#x27;
adding &#x27;bittensor-10.5.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;bittensor-10.5.0.dist-info/METADATA&#x27;
adding &#x27;bittensor-10.5.0.dist-info/WHEEL&#x27;
adding &#x27;bittensor-10.5.0.dist-info/top_level.txt&#x27;
adding &#x27;bittensor-10.5.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built bittensor-10.5.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/bittensor-10.5.0...OK
Repacking wheel as ./bittensor-10.5.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for bittensor-10.5.0-py3-none-any.whl
  - cyscale==0.5.0 not satisfied by version 0.7.0</pre>

scap-security-guide
<pre>  File &quot;/build/source/build-scripts/build_sce.py&quot;, line 33, in &lt;module&gt;
    import ssg.build_sce
  File &quot;/build/source/ssg/build_sce.py&quot;, line 8, in &lt;module&gt;
    from .build_yaml import Rule, DocumentationNotComplete
  File &quot;/build/source/ssg/build_yaml.py&quot;, line 22, in &lt;module&gt;
    from .build_cpe import CPEALLogicalTest, CPEALCheckFactRef, ProductCPEs
  File &quot;/build/source/ssg/build_cpe.py&quot;, line 15, in &lt;module&gt;
    from .boolean_expression import Algebra, Symbol, Function
  File &quot;/build/source/ssg/boolean_expression.py&quot;, line 6, in &lt;module&gt;
    from ssg import requirement_specs
  File &quot;/build/source/ssg/requirement_specs.py&quot;, line 5, in &lt;module&gt;
    import pkg_resources
ModuleNotFoundError: No module named &#x27;pkg_resources&#x27;
make[2]: *** [alinux2/CMakeFiles/generate-internal-alinux2-sce-metadata.json.dir/build.make:73: alinux2/checks/sce/metadata.json] Error 1
make[1]: *** [CMakeFiles/Makefile2:4353: alinux2/CMakeFiles/generate-internal-alinux2-sce-metadata.json.dir/all] Error 2
make[2]: *** [anolis23/CMakeFiles/generate-internal-anolis23-sce-metadata.json.dir/build.make:73: anolis23/checks/sce/metadata.json] Error 1
make[1]: *** [CMakeFiles/Makefile2:9353: anolis23/CMakeFiles/generate-internal-anolis23-sce-metadata.json.dir/all] Error 2
make[2]: *** [ubuntu2404/CMakeFiles/generate-internal-ubuntu2404-sce-metadata.json.dir/build.make:73: ubuntu2404/checks/sce/metadata.json] Error 1
make[1]: *** [CMakeFiles/Makefile2:47421: ubuntu2404/CMakeFiles/generate-internal-ubuntu2404-sce-metadata.json.dir/all] Error 2
make: *** [Makefile:166: all] Error 2</pre>
