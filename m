From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jack-client: init at 0.5.5
Date: Sun, 21 Jun 2026 09:36:30 +0000
Message-ID: <533115.c4761545926@nixpkgs.nixlore.dev>
In-Reply-To: <533115@nixpkgs.nixlore.dev>
References: <533115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533115#issuecomment-4761545926
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#533115](https://github.com/NixOS/nixpkgs/pull/533115)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 533115`
Commit: [`259f239cf019eea6fa7ea2acd7c41d5062d00e1a`](https://github.com/NixOS/nixpkgs/commit/259f239cf019eea6fa7ea2acd7c41d5062d00e1a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/259f239cf019eea6fa7ea2acd7c41d5062d00e1a..pull/533115/head))
Merge: [`62fd2396e5947b6da493a91248792fe94269cbcb`](https://github.com/NixOS/nixpkgs/commit/62fd2396e5947b6da493a91248792fe94269cbcb)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/27898201049

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.jack-client
- python314Packages.jack-client

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.jack-client
- python314Packages.jack-client

---
### `x86_64-darwin` (sandbox = false)

  :x: 2 packages failed to build:

- python313Packages.jack-client
- python314Packages.jack-client

---

python313Packages.jack-client
<pre>007
008 Then, you most likely want to create a new `jack.Client`:
009
010 &gt;&gt;&gt; client = jack.Client(&#x27;MyGreatClient&#x27;)
UNEXPECTED EXCEPTION: JackOpenError(&#x27;MyGreatClient&#x27;, &lt;jack.Status 0x11: failure, server_failed&gt;)
Traceback (most recent call last):
  File &quot;/nix/store/fyyi8b1dpk3xpjnn52rznnpvlyivds97-python3-3.13.13/lib/python3.13/doctest.py&quot;, line 1398, in __run
    exec(compile(example.source, filename, &quot;single&quot;,
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                 compileflags, True), test.globs)
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;doctest usage.rst[1]&gt;&quot;, line 1, in &lt;module&gt;
  File &quot;/nix/store/qplsp7br0808sc4k8jzk93zavrmvxv91-python3.13-jack-client-0.5.5/lib/python3.13/site-packages/jack.py&quot;, line 216, in __init__
    raise JackOpenError(name, self._status)
jack.JackOpenError: Error initializing &quot;MyGreatClient&quot;: &lt;jack.Status 0x11: failure, server_failed&gt;
/nix/build/nix-11037-1583481048/source/doc/usage.rst:10: UnexpectedException
=========================== short test summary info ============================
FAILED doc/usage.rst::usage.rst
============================== 1 failed in 6.66s ===============================
/nix/store/lb2ws01j72287hxpzcas6hhpfghaacsj-stdenv-darwin/setup: line 273: kill: (12573) - No such process</pre>

python314Packages.jack-client
<pre>002 =====
003
004 First, import the module:
005
006 &gt;&gt;&gt; import jack
007
008 Then, you most likely want to create a new `jack.Client`:
009
010 &gt;&gt;&gt; client = jack.Client(&#x27;MyGreatClient&#x27;)
UNEXPECTED EXCEPTION: JackOpenError(&#x27;MyGreatClient&#x27;, &lt;jack.Status 0x11: failure, server_failed&gt;)
Traceback (most recent call last):
  File &quot;&lt;doctest usage.rst[1]&gt;&quot;, line 1, in &lt;module&gt;
  File &quot;/nix/store/knx6vn1xkdwahf2rplk0jpjl96z2nrdc-python3.14-jack-client-0.5.5/lib/python3.14/site-packages/jack.py&quot;, line 216, in __init__
    raise JackOpenError(name, self._status)
jack.JackOpenError: Error initializing &quot;MyGreatClient&quot;: &lt;jack.Status 0x11: failure, server_failed&gt;
/nix/build/nix-11037-1583481049/source/doc/usage.rst:10: UnexpectedException
=========================== short test summary info ============================
FAILED doc/usage.rst::usage.rst
============================== 1 failed in 6.45s ===============================
/nix/store/lb2ws01j72287hxpzcas6hhpfghaacsj-stdenv-darwin/setup: line 273: kill: (12574) - No such process</pre>

---
### `aarch64-darwin` (sandbox = false)

  :x: 2 packages failed to build:

- python313Packages.jack-client
- python314Packages.jack-client

---

python313Packages.jack-client
<pre>007
008 Then, you most likely want to create a new `jack.Client`:
009
010 &gt;&gt;&gt; client = jack.Client(&#x27;MyGreatClient&#x27;)
UNEXPECTED EXCEPTION: JackOpenError(&#x27;MyGreatClient&#x27;, &lt;jack.Status 0x11: failure, server_failed&gt;)
Traceback (most recent call last):
  File &quot;/nix/store/ygxqin6ydzjfawywqpp5pal8wv6sf5bh-python3-3.13.13/lib/python3.13/doctest.py&quot;, line 1398, in __run
    exec(compile(example.source, filename, &quot;single&quot;,
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                 compileflags, True), test.globs)
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;doctest usage.rst[1]&gt;&quot;, line 1, in &lt;module&gt;
  File &quot;/nix/store/qda81c57d1xa77rwaxb4j0j10mqla27w-python3.13-jack-client-0.5.5/lib/python3.13/site-packages/jack.py&quot;, line 216, in __init__
    raise JackOpenError(name, self._status)
jack.JackOpenError: Error initializing &quot;MyGreatClient&quot;: &lt;jack.Status 0x11: failure, server_failed&gt;
/nix/build/nix-5524-1897805150/source/doc/usage.rst:10: UnexpectedException
=========================== short test summary info ============================
FAILED doc/usage.rst::usage.rst
============================== 1 failed in 6.79s ===============================
/nix/store/h7wdlg8glf70h0y97apnwblbvrc3cwhl-stdenv-darwin/setup: line 273: kill: (6019) - No such process</pre>

python314Packages.jack-client
<pre>002 =====
003
004 First, import the module:
005
006 &gt;&gt;&gt; import jack
007
008 Then, you most likely want to create a new `jack.Client`:
009
010 &gt;&gt;&gt; client = jack.Client(&#x27;MyGreatClient&#x27;)
UNEXPECTED EXCEPTION: JackOpenError(&#x27;MyGreatClient&#x27;, &lt;jack.Status 0x11: failure, server_failed&gt;)
Traceback (most recent call last):
  File &quot;&lt;doctest usage.rst[1]&gt;&quot;, line 1, in &lt;module&gt;
  File &quot;/nix/store/rw7qwpmgi4awv5vyl2pln2v9b7vzj4lx-python3.14-jack-client-0.5.5/lib/python3.14/site-packages/jack.py&quot;, line 216, in __init__
    raise JackOpenError(name, self._status)
jack.JackOpenError: Error initializing &quot;MyGreatClient&quot;: &lt;jack.Status 0x11: failure, server_failed&gt;
/nix/build/nix-5524-1897805151/source/doc/usage.rst:10: UnexpectedException
=========================== short test summary info ============================
FAILED doc/usage.rst::usage.rst
============================== 1 failed in 6.57s ===============================
/nix/store/h7wdlg8glf70h0y97apnwblbvrc3cwhl-stdenv-darwin/setup: line 273: kill: (6024) - No such process</pre>
