From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.braintree: 4.41.0 -> 4.42.0
Date: Wed, 15 Apr 2026 00:31:05 +0000
Message-ID: <488094.c4248268175@nixpkgs.nixlore.dev>
In-Reply-To: <488094@nixpkgs.nixlore.dev>
References: <488094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488094#issuecomment-4248268175
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 488094`
Commit: `2ea350457cd040118872e53c11bdf6cf1fa7e051`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.braintree
- python313Packages.braintree.dist
- python314Packages.braintree
- python314Packages.braintree.dist

---

Error logs: `x86_64-linux`

python313Packages.braintree
<pre>/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/integration/test_http.py:2: in &lt;module&gt;
    from distutils.version import LooseVersion
E   ModuleNotFoundError: No module named &#x27;distutils&#x27;
=============================== warnings summary ===============================
braintree/dispute.py:83
  /build/source/braintree/dispute.py:83: DeprecationWarning: Use ProtectionLevel enum instead
    warnings.warn(&quot;Use ProtectionLevel enum instead&quot;, DeprecationWarning)

braintree/search.py:79
  /build/source/braintree/search.py:79: DeprecationWarning: Use protection_level parameter instead
    warnings.warn(&quot;Use protection_level parameter instead&quot;, DeprecationWarning)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/integration/test_http.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
========================= 2 warnings, 1 error in 1.56s =========================</pre>

python314Packages.braintree
<pre>/nix/store/qr0wqh2damb6asnyz4jkx61id5yg3qh2-python3-3.14.3/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/integration/test_http.py:2: in &lt;module&gt;
    from distutils.version import LooseVersion
E   ModuleNotFoundError: No module named &#x27;distutils&#x27;
=============================== warnings summary ===============================
braintree/dispute.py:83
  /build/source/braintree/dispute.py:83: DeprecationWarning: Use ProtectionLevel enum instead
    warnings.warn(&quot;Use ProtectionLevel enum instead&quot;, DeprecationWarning)

braintree/search.py:79
  /build/source/braintree/search.py:79: DeprecationWarning: Use protection_level parameter instead
    warnings.warn(&quot;Use protection_level parameter instead&quot;, DeprecationWarning)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/integration/test_http.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
========================= 2 warnings, 1 error in 1.50s =========================</pre>
