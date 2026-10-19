From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check50: 3.4.0 -> 3.5.1
Date: Mon, 19 Oct 2026 17:58:32 +0000
Message-ID: <576045.c6273747963@nixpkgs.nixlore.dev>
In-Reply-To: <576045@nixpkgs.nixlore.dev>
References: <576045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576045#issuecomment-6273747963
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 576045 --tests`
Commit: `8064bc60cc82cf7d0da1c45b48fcbd5d0222012e`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- check50

---

check50
<pre>    raise RuntimeError(&quot;Could not determine home directory.&quot;)
RuntimeError: Could not determine home directory.
Did not find version 3.5.0 in the output of the command /nix/store/4rixb636ql0vf6v9nmwdbdxia6wa7ff4-check50-3.5.0/bin/check50 --help
Traceback (most recent call last):
  File &quot;{{storeDir}}/bin/.check50-wrapped&quot;, line 6, in &lt;module&gt;
    from check50.__main__ import main
  File &quot;{{storeDir}}/lib/python3.14/site-packages/check50/__init__.py&quot;, line 26, in &lt;module&gt;
    from ._api import (
    ...&lt;9 lines&gt;...
    )
  File &quot;{{storeDir}}/lib/python3.14/site-packages/check50/_api.py&quot;, line 13, in &lt;module&gt;
    from . import internal, regex
  File &quot;{{storeDir}}/lib/python3.14/site-packages/check50/internal.py&quot;, line 8, in &lt;module&gt;
    import lib50
  File &quot;{{storeDir}}/lib/python3.14/site-packages/lib50/__init__.py&quot;, line 8, in &lt;module&gt;
    _LOCAL_PATH = _pathlib.Path(&quot;~/.local/share/lib50&quot;).expanduser().absolute()
                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;{{storeDir}}/lib/python3.14/pathlib/__init__.py&quot;, line 1249, in expanduser
    raise RuntimeError(&quot;Could not determine home directory.&quot;)
RuntimeError: Could not determine home directory.</pre>
