From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.facedancer: 3.1.1 -> 3.1.2
Date: Tue, 10 Feb 2026 22:44:20 +0000
Message-ID: <489229.c3881131709@nixpkgs.nixlore.dev>
In-Reply-To: <489229@nixpkgs.nixlore.dev>
References: <489229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489229#issuecomment-3881131709
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 489229`
Commit: `5a84abebfb8e7cfc31fa4d054aa314dbb3b77e11`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.facedancer
- python314Packages.facedancer.dist

  :white_check_mark: 2 packages built:

- python313Packages.facedancer
- python313Packages.facedancer.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.facedancer
- python314Packages.facedancer.dist

  :white_check_mark: 2 packages built:

- python313Packages.facedancer
- python313Packages.facedancer.dist

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- python314Packages.facedancer
- python314Packages.facedancer.dist

  :white_check_mark: 2 packages built:

- python313Packages.facedancer
- python313Packages.facedancer.dist

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python314Packages.facedancer
- python314Packages.facedancer.dist

  :white_check_mark: 2 packages built:

- python313Packages.facedancer
- python313Packages.facedancer.dist

---

Error logs: `x86_64-linux`

python314Packages.facedancer
<pre>  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/4zxii158bnvj5k0znarih24xzwxrg2f0-python3.14-facedancer-3.1.2/lib/python3.14/site-packages/facedancer/__init__.py&quot;, line 2, in &lt;module&gt;
    from .device        import USBDevice
  File &quot;/nix/store/4zxii158bnvj5k0znarih24xzwxrg2f0-python3.14-facedancer-3.1.2/lib/python3.14/site-packages/facedancer/device.py&quot;, line 29, in &lt;module&gt;
    from .configuration import USBConfiguration
  File &quot;/nix/store/4zxii158bnvj5k0znarih24xzwxrg2f0-python3.14-facedancer-3.1.2/lib/python3.14/site-packages/facedancer/configuration.py&quot;, line 21, in &lt;module&gt;
    class USBConfiguration(USBDescribable, AutoInstantiable, USBRequestHandler):
    ...&lt;290 lines&gt;...
            return textwrap.indent(code, indent * &#x27; &#x27;)
  File &quot;/nix/store/4zxii158bnvj5k0znarih24xzwxrg2f0-python3.14-facedancer-3.1.2/lib/python3.14/site-packages/facedancer/magic.py&quot;, line 23, in __new__
    return dataclass(new_cls, kw_only=True)
  File &quot;/nix/store/hd3h6gjpy7pf5himwf8sfqb3108pz5ld-python3-3.14.2/lib/python3.14/dataclasses.py&quot;, line 1442, in dataclass
    return wrap(cls)
  File &quot;/nix/store/hd3h6gjpy7pf5himwf8sfqb3108pz5ld-python3-3.14.2/lib/python3.14/dataclasses.py&quot;, line 1432, in wrap
    return _process_class(cls, init, repr, eq, order, unsafe_hash,
                          frozen, match_args, kw_only, slots,
                          weakref_slot)
  File &quot;/nix/store/hd3h6gjpy7pf5himwf8sfqb3108pz5ld-python3-3.14.2/lib/python3.14/dataclasses.py&quot;, line 1090, in _process_class
    raise TypeError(f&#x27;{name!r} is a field but has no type annotation&#x27;)
TypeError: &#x27;interfaces&#x27; is a field but has no type annotation</pre>

---

Error logs: `aarch64-linux`

python314Packages.facedancer
<pre>  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/fz78pmgkx55jp953chh7dfys18i4v481-python3.14-facedancer-3.1.2/lib/python3.14/site-packages/facedancer/__init__.py&quot;, line 2, in &lt;module&gt;
    from .device        import USBDevice
  File &quot;/nix/store/fz78pmgkx55jp953chh7dfys18i4v481-python3.14-facedancer-3.1.2/lib/python3.14/site-packages/facedancer/device.py&quot;, line 29, in &lt;module&gt;
    from .configuration import USBConfiguration
  File &quot;/nix/store/fz78pmgkx55jp953chh7dfys18i4v481-python3.14-facedancer-3.1.2/lib/python3.14/site-packages/facedancer/configuration.py&quot;, line 21, in &lt;module&gt;
    class USBConfiguration(USBDescribable, AutoInstantiable, USBRequestHandler):
    ...&lt;290 lines&gt;...
            return textwrap.indent(code, indent * &#x27; &#x27;)
  File &quot;/nix/store/fz78pmgkx55jp953chh7dfys18i4v481-python3.14-facedancer-3.1.2/lib/python3.14/site-packages/facedancer/magic.py&quot;, line 23, in __new__
    return dataclass(new_cls, kw_only=True)
  File &quot;/nix/store/9zj2a40gbfh9scynfmfs1s9wx2q01yv3-python3-3.14.2/lib/python3.14/dataclasses.py&quot;, line 1442, in dataclass
    return wrap(cls)
  File &quot;/nix/store/9zj2a40gbfh9scynfmfs1s9wx2q01yv3-python3-3.14.2/lib/python3.14/dataclasses.py&quot;, line 1432, in wrap
    return _process_class(cls, init, repr, eq, order, unsafe_hash,
                          frozen, match_args, kw_only, slots,
                          weakref_slot)
  File &quot;/nix/store/9zj2a40gbfh9scynfmfs1s9wx2q01yv3-python3-3.14.2/lib/python3.14/dataclasses.py&quot;, line 1090, in _process_class
    raise TypeError(f&#x27;{name!r} is a field but has no type annotation&#x27;)
TypeError: &#x27;interfaces&#x27; is a field but has no type annotation</pre>

---

Error logs: `x86_64-darwin`

python314Packages.facedancer
<pre>  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/qxzlpmi9p9p3cmw3l4087s0l486qjz3p-python3.14-facedancer-3.1.2/lib/python3.14/site-packages/facedancer/__init__.py&quot;, line 2, in &lt;module&gt;
    from .device        import USBDevice
  File &quot;/nix/store/qxzlpmi9p9p3cmw3l4087s0l486qjz3p-python3.14-facedancer-3.1.2/lib/python3.14/site-packages/facedancer/device.py&quot;, line 29, in &lt;module&gt;
    from .configuration import USBConfiguration
  File &quot;/nix/store/qxzlpmi9p9p3cmw3l4087s0l486qjz3p-python3.14-facedancer-3.1.2/lib/python3.14/site-packages/facedancer/configuration.py&quot;, line 21, in &lt;module&gt;
    class USBConfiguration(USBDescribable, AutoInstantiable, USBRequestHandler):
    ...&lt;290 lines&gt;...
            return textwrap.indent(code, indent * &#x27; &#x27;)
  File &quot;/nix/store/qxzlpmi9p9p3cmw3l4087s0l486qjz3p-python3.14-facedancer-3.1.2/lib/python3.14/site-packages/facedancer/magic.py&quot;, line 23, in __new__
    return dataclass(new_cls, kw_only=True)
  File &quot;/nix/store/0mnhsagxg8cp6cr9g0fz2dihw469ih8s-python3-3.14.2/lib/python3.14/dataclasses.py&quot;, line 1442, in dataclass
    return wrap(cls)
  File &quot;/nix/store/0mnhsagxg8cp6cr9g0fz2dihw469ih8s-python3-3.14.2/lib/python3.14/dataclasses.py&quot;, line 1432, in wrap
    return _process_class(cls, init, repr, eq, order, unsafe_hash,
                          frozen, match_args, kw_only, slots,
                          weakref_slot)
  File &quot;/nix/store/0mnhsagxg8cp6cr9g0fz2dihw469ih8s-python3-3.14.2/lib/python3.14/dataclasses.py&quot;, line 1090, in _process_class
    raise TypeError(f&#x27;{name!r} is a field but has no type annotation&#x27;)
TypeError: &#x27;interfaces&#x27; is a field but has no type annotation</pre>

---

Error logs: `aarch64-darwin`

python314Packages.facedancer
<pre>  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/xn1hjqaivnzn2v3d6nq2dq19qzrrvf5y-python3.14-facedancer-3.1.2/lib/python3.14/site-packages/facedancer/__init__.py&quot;, line 2, in &lt;module&gt;
    from .device        import USBDevice
  File &quot;/nix/store/xn1hjqaivnzn2v3d6nq2dq19qzrrvf5y-python3.14-facedancer-3.1.2/lib/python3.14/site-packages/facedancer/device.py&quot;, line 29, in &lt;module&gt;
    from .configuration import USBConfiguration
  File &quot;/nix/store/xn1hjqaivnzn2v3d6nq2dq19qzrrvf5y-python3.14-facedancer-3.1.2/lib/python3.14/site-packages/facedancer/configuration.py&quot;, line 21, in &lt;module&gt;
    class USBConfiguration(USBDescribable, AutoInstantiable, USBRequestHandler):
    ...&lt;290 lines&gt;...
            return textwrap.indent(code, indent * &#x27; &#x27;)
  File &quot;/nix/store/xn1hjqaivnzn2v3d6nq2dq19qzrrvf5y-python3.14-facedancer-3.1.2/lib/python3.14/site-packages/facedancer/magic.py&quot;, line 23, in __new__
    return dataclass(new_cls, kw_only=True)
  File &quot;/nix/store/8bwmgvfcyys3kfia055ih7gask3fid7s-python3-3.14.2/lib/python3.14/dataclasses.py&quot;, line 1442, in dataclass
    return wrap(cls)
  File &quot;/nix/store/8bwmgvfcyys3kfia055ih7gask3fid7s-python3-3.14.2/lib/python3.14/dataclasses.py&quot;, line 1432, in wrap
    return _process_class(cls, init, repr, eq, order, unsafe_hash,
                          frozen, match_args, kw_only, slots,
                          weakref_slot)
  File &quot;/nix/store/8bwmgvfcyys3kfia055ih7gask3fid7s-python3-3.14.2/lib/python3.14/dataclasses.py&quot;, line 1090, in _process_class
    raise TypeError(f&#x27;{name!r} is a field but has no type annotation&#x27;)
TypeError: &#x27;interfaces&#x27; is a field but has no type annotation</pre>
