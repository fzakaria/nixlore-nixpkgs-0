From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sqlobject: remove paste from dependencies
Date: Sat, 04 Jul 2026 19:00:01 +0000
Message-ID: <538451.c4883487785@nixpkgs.nixlore.dev>
In-Reply-To: <538451@nixpkgs.nixlore.dev>
References: <538451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538451#issuecomment-4883487785
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 538451`
Commit: `963522383e6bfda226e3e7f5da125a1a10f90dfc`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- blink-qt

  :white_check_mark: 2 packages built:

- python313Packages.sqlobject
- python314Packages.sqlobject

---

blink-qt
<pre>  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/0rsm1cp7q05s606vsp5jamjadxw2ikcq-blink-qt-6.0.4/lib/python3.14/site-packages/blink/__init__.py&quot;, line 17, in &lt;module&gt;
    from sipsimple.application import SIPApplication
  File &quot;/nix/store/hgd8dp2cpjq7jhs8ikhv808b0x56g6na-python3.14-python3-sipsimple-5.3.3.2/lib/python3.14/site-packages/sipsimple/application.py&quot;, line 27, in &lt;module&gt;
    from sipsimple.account import AccountManager
  File &quot;/nix/store/hgd8dp2cpjq7jhs8ikhv808b0x56g6na-python3.14-python3-sipsimple-5.3.3.2/lib/python3.14/site-packages/sipsimple/account/__init__.py&quot;, line 27, in &lt;module&gt;
    from sipsimple.account.xcap import XCAPManager
  File &quot;/nix/store/hgd8dp2cpjq7jhs8ikhv808b0x56g6na-python3.14-python3-sipsimple-5.3.3.2/lib/python3.14/site-packages/sipsimple/account/xcap/__init__.py&quot;, line 17, in &lt;module&gt;
    from xcaplib.green import XCAPClient
  File &quot;/nix/store/8y151s809xr7gama4bnpj2ly12k5l53p-python3.14-xcaplib-2.0.2-unstable-2026-01-23/lib/python3.14/site-packages/xcaplib/green.py&quot;, line 2, in &lt;module&gt;
    from eventlib.green import socket, ssl, httplib, urllib2
  File &quot;/nix/store/81blbfndj6qh68pbnjpwh7dspdbvlq5q-python3.14-python3-eventlib-0.3.1/lib/python3.14/site-packages/eventlib/green/urllib2.py&quot;, line 29, in &lt;module&gt;
    from eventlib.green.urllib import (unwrap, unquote, splittype, splithost, quote,
         addinfourl, splitport, splitquery,
         splitattr, ftpwrapper, noheaders, splituser, splitpasswd, splitvalue)
  File &quot;/nix/store/81blbfndj6qh68pbnjpwh7dspdbvlq5q-python3.14-python3-eventlib-0.3.1/lib/python3.14/site-packages/eventlib/green/urllib.py&quot;, line 10, in &lt;module&gt;
    from urllib.request import( __all__, __version__, MAXFTPCACHE, ftpcache, ftpwrapper, _noheaders, noheaders, proxy_bypass, addinfourl, url2pathname, getproxies)
ImportError: cannot import name &#x27;MAXFTPCACHE&#x27; from &#x27;urllib.request&#x27; (/nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6/lib/python3.14/urllib/request.py)</pre>
