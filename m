From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sigstore: 4.2.0 -> 4.5.1
Date: Wed, 28 Oct 2026 17:32:38 +0000
Message-ID: <580140.c6476056060@nixpkgs.nixlore.dev>
In-Reply-To: <580140@nixpkgs.nixlore.dev>
References: <580140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580140#issuecomment-6476056060
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 580140`
Commit: `018fddc9b21745800c836c14056af9d3d293065a`

---
### `x86_64-linux`

  ❌ 4 packages failed to build:

- python313Packages.model-signing
- python313Packages.kagglehub
- python314Packages.model-signing
- python314Packages.kagglehub

  ✅ 8 packages built:

- python313Packages.kernels
- python313Packages.sigstore
- ggshield
- python314Packages.sigstore
- python314Packages.kernels
- python314Packages.heretic-llm
- python313Packages.heretic-llm
- heretic

---

python313Packages.model-signing
<pre>                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/4168xqs4l5jbfc7xyi9zrhdhszx0pnlb-python3-3.13.16/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1404, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1369, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1340, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1027, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/gb93r7a1m5d2dgl2si1m42na2n3vkpd1-python3.13-model-signing-1.1.1/lib/python3.13/site-packages/model_signing/__init__.py&quot;, line 124, in &lt;module&gt;
    from model_signing import signing
  File &quot;/nix/store/gb93r7a1m5d2dgl2si1m42na2n3vkpd1-python3.13-model-signing-1.1.1/lib/python3.13/site-packages/model_signing/signing.py&quot;, line 51, in &lt;module&gt;
    from model_signing._signing import sign_certificate as certificate
  File &quot;/nix/store/gb93r7a1m5d2dgl2si1m42na2n3vkpd1-python3.13-model-signing-1.1.1/lib/python3.13/site-packages/model_signing/_signing/sign_certificate.py&quot;, line 29, in &lt;module&gt;
    from OpenSSL import crypto
ModuleNotFoundError: No module named &#x27;OpenSSL&#x27;</pre>

python314Packages.model-signing
<pre>                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1406, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 763, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/far9gaifacsis1p97v8z6d45cc2mjdgz-python3.14-model-signing-1.1.1/lib/python3.14/site-packages/model_signing/__init__.py&quot;, line 124, in &lt;module&gt;
    from model_signing import signing
  File &quot;/nix/store/far9gaifacsis1p97v8z6d45cc2mjdgz-python3.14-model-signing-1.1.1/lib/python3.14/site-packages/model_signing/signing.py&quot;, line 51, in &lt;module&gt;
    from model_signing._signing import sign_certificate as certificate
  File &quot;/nix/store/far9gaifacsis1p97v8z6d45cc2mjdgz-python3.14-model-signing-1.1.1/lib/python3.14/site-packages/model_signing/_signing/sign_certificate.py&quot;, line 29, in &lt;module&gt;
    from OpenSSL import crypto
ModuleNotFoundError: No module named &#x27;OpenSSL&#x27;</pre>
