From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aemet-opendata: 0.6.4 -> 0.6.5
Date: Mon, 07 Dec 2026 23:04:55 +0000
Message-ID: <598621.c7498956587@nixpkgs.nixlore.dev>
In-Reply-To: <598621@nixpkgs.nixlore.dev>
References: <598621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598621#issuecomment-7498956587
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 598621`
Commit: `3d132c7310ab7752f95259d2390f0e31049ba332`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- python313Packages.aemet-opendata

---

python313Packages.aemet-opendata
<pre>                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/mfgf8il6inzz4fk90aq1zjha52mn0mjl-python3-3.13.18/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1404, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1369, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1312, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1404, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1369, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1340, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1027, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/1flf4gnh3kga4m689bawcahc9yi2hwqh-python3.13-aemet-opendata-0.6.5/lib/python3.13/site-packages/aemet_opendata/__init__.py&quot;, line 3, in &lt;module&gt;
    from .interface import AEMET
  File &quot;/nix/store/1flf4gnh3kga4m689bawcahc9yi2hwqh-python3.13-aemet-opendata-0.6.5/lib/python3.13/site-packages/aemet_opendata/interface.py&quot;, line 626
    except AuthError, TooManyRequests:
           ^^^^^^^^^^^^^^^^^^^^^^^^^^
SyntaxError: multiple exception types must be parenthesized</pre>
