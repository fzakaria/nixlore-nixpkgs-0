From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flashinfer: add missing `requests` dependency
Date: Thu, 23 Jul 2026 14:02:10 +0000
Message-ID: <544692.c5059322346@nixpkgs.nixlore.dev>
In-Reply-To: <544692@nixpkgs.nixlore.dev>
References: <544692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544692#issuecomment-5059322346
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 544692 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `0560127f410f994093de2601d1547f5345d7930f`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.flashinfer
- python314Packages.flashinfer

---

python313Packages.flashinfer
<pre>Traceback (most recent call last):
  File &quot;/nix/store/hwxyyva16ymysk5i1jwpx307gdlimiqm-python3-3.13.14/lib/python3.13/importlib/metadata/__init__.py&quot;, line 407, in from_name
    return next(iter(cls.discover(name=name)))
StopIteration

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    from importlib.metadata import version; import sys; print(version(sys.argv[1]))
                                                              ~~~~~~~^^^^^^^^^^^^^
  File &quot;/nix/store/hwxyyva16ymysk5i1jwpx307gdlimiqm-python3-3.13.14/lib/python3.13/importlib/metadata/__init__.py&quot;, line 987, in version
    return distribution(distribution_name).version
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/hwxyyva16ymysk5i1jwpx307gdlimiqm-python3-3.13.14/lib/python3.13/importlib/metadata/__init__.py&quot;, line 960, in distribution
    return Distribution.from_name(distribution_name)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/hwxyyva16ymysk5i1jwpx307gdlimiqm-python3-3.13.14/lib/python3.13/importlib/metadata/__init__.py&quot;, line 409, in from_name
    raise PackageNotFoundError(name)
importlib.metadata.PackageNotFoundError: No package metadata was found for flashinfer</pre>

python314Packages.flashinfer
<pre>Traceback (most recent call last):
  File &quot;/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py&quot;, line 407, in from_name
    return next(iter(cls.discover(name=name)))
StopIteration

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    from importlib.metadata import version; import sys; print(version(sys.argv[1]))
                                                              ~~~~~~~^^^^^^^^^^^^^
  File &quot;/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py&quot;, line 987, in version
    return distribution(distribution_name).version
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py&quot;, line 960, in distribution
    return Distribution.from_name(distribution_name)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py&quot;, line 409, in from_name
    raise PackageNotFoundError(name)
importlib.metadata.PackageNotFoundError: No package metadata was found for flashinfer</pre>
