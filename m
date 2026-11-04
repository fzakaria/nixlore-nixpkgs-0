From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.rfc3161-client: fix build
Date: Wed, 04 Nov 2026 23:49:05 +0000
Message-ID: <583382.c6645436936@nixpkgs.nixlore.dev>
In-Reply-To: <583382@nixpkgs.nixlore.dev>
References: <583382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583382#issuecomment-6645436936
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 583382`
Commit: `f546e24096f6996aa2d37d4de908683801221459`

---
### `x86_64-linux`

  ❌ 17 packages failed to build:

- python313Packages.kernels
- python313Packages.kagglehub
- python313Packages.model-signing
- ggshield
- python313Packages.playwrightcapture
- python313Packages.sigstore
- lacus
- python314Packages.kernels
- python314Packages.lacuscore
- python314Packages.model-signing
- python314Packages.playwrightcapture
- python314Packages.sigstore
- python314Packages.kagglehub
- python313Packages.lacuscore
- heretic
- python313Packages.heretic-llm
- python314Packages.heretic-llm

  ✅ 2 packages built:

- python313Packages.rfc3161-client
- python314Packages.rfc3161-client

---

Error logs: `x86_64-linux`

python313Packages.playwrightcapture
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/rm0rvb03awsc448vj2sifkynqjpz158x-python3-3.13.18/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1404, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1369, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1340, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1027, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/2f8vcnzcnwrcvygffr1l8w0s31h96ggs-python3.13-playwrightcapture-1.41.2/lib/python3.13/site-packages/playwrightcapture/__init__.py&quot;, line 1, in &lt;module&gt;
    from .capture import Capture  # noqa
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/2f8vcnzcnwrcvygffr1l8w0s31h96ggs-python3.13-playwrightcapture-1.41.2/lib/python3.13/site-packages/playwrightcapture/capture.py&quot;, line 44, in &lt;module&gt;
    from .socks5dnslookup import Socks5Resolver
  File &quot;/nix/store/2f8vcnzcnwrcvygffr1l8w0s31h96ggs-python3.13-playwrightcapture-1.41.2/lib/python3.13/site-packages/playwrightcapture/socks5dnslookup.py&quot;, line 14, in &lt;module&gt;
    from dns._asyncio_backend import _maybe_wait_for, StreamSocket, Backend
ImportError: cannot import name &#x27;StreamSocket&#x27; from &#x27;dns._asyncio_backend&#x27; (/nix/store/gx479r556ajdmjhl88ywgcmrj23p276g-python3.13-dnspython-2.9.0/lib/python3.13/site-packages/dns/_asyncio_backend.py)</pre>

python313Packages.sigstore
<pre>Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/4dlwwymp3vpmrr619v6mgydv7ls40z6y-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/uv.lock&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

ERROR Unmet dependencies (checked against /nix/store/rm0rvb03awsc448vj2sifkynqjpz158x-python3-3.13.18/bin/python3.13):
        uv_build&lt;0.13.0,&gt;=0.12.0
                wanted: &lt;0.13.0,&gt;=0.12.0
                found: 0.13.4</pre>

python314Packages.playwrightcapture
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1406, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 763, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/4b0fyac4w4qwnnlwzci2hcg1m9cfjjv6-python3.14-playwrightcapture-1.41.2/lib/python3.14/site-packages/playwrightcapture/__init__.py&quot;, line 1, in &lt;module&gt;
    from .capture import Capture  # noqa
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/4b0fyac4w4qwnnlwzci2hcg1m9cfjjv6-python3.14-playwrightcapture-1.41.2/lib/python3.14/site-packages/playwrightcapture/capture.py&quot;, line 44, in &lt;module&gt;
    from .socks5dnslookup import Socks5Resolver
  File &quot;/nix/store/4b0fyac4w4qwnnlwzci2hcg1m9cfjjv6-python3.14-playwrightcapture-1.41.2/lib/python3.14/site-packages/playwrightcapture/socks5dnslookup.py&quot;, line 14, in &lt;module&gt;
    from dns._asyncio_backend import _maybe_wait_for, StreamSocket, Backend
ImportError: cannot import name &#x27;StreamSocket&#x27; from &#x27;dns._asyncio_backend&#x27; (/nix/store/bqj517lgn84gas9vrx445niwpr0vkdk0-python3.14-dnspython-2.9.0/lib/python3.14/site-packages/dns/_asyncio_backend.py)</pre>

python314Packages.sigstore
<pre>Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/4dlwwymp3vpmrr619v6mgydv7ls40z6y-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/uv.lock&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

ERROR Unmet dependencies (checked against /nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/bin/python3.14):
        uv_build&lt;0.13.0,&gt;=0.12.0
                wanted: &lt;0.13.0,&gt;=0.12.0
                found: 0.13.4</pre>
