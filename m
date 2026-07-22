From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xmlrpc_c: enable __structuredAttrs, strictDeps
Date: Wed, 22 Jul 2026 07:15:47 +0000
Message-ID: <544244.c5043000231@nixpkgs.nixlore.dev>
In-Reply-To: <544244@nixpkgs.nixlore.dev>
References: <544244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544244#issuecomment-5043000231
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 544244`
Commit: `77aa4da574ecc2b714ef8ad4b58ae76eb07566ef`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- freeipa

  :white_check_mark: 6 packages built:

- driversi686Linux.intel-vaapi-driver
- immersed
- intel-gpu-tools
- intel-vaapi-driver
- tlf
- xmlrpc_c

---

freeipa
<pre>  File &quot;{{storeDir}}/bin/.ipa-wrapped&quot;, line 28, in &lt;module&gt;
    from ipaclient.__main__ import main
  File &quot;{{storeDir}}/lib/python3.14/site-packages/ipaclient/__main__.py&quot;, line 7, in &lt;module&gt;
    from ipalib import api, cli
  File &quot;{{storeDir}}/lib/python3.14/site-packages/ipalib/__init__.py&quot;, line 884, in &lt;module&gt;
    from ipapython.version import VERSION as __version__
  File &quot;{{storeDir}}/lib/python3.14/site-packages/ipapython/version.py&quot;, line 20, in &lt;module&gt;
    from pkg_resources import parse_version
ModuleNotFoundError: No module named &#x27;pkg_resources&#x27;
Did not find version 4.12.5 in the output of the command /nix/store/9iih78mfq8xy75hxmpqaj22qbn64v795-freeipa-4.12.5/bin/ipa --help
Traceback (most recent call last):
  File &quot;{{storeDir}}/bin/.ipa-wrapped&quot;, line 28, in &lt;module&gt;
    from ipaclient.__main__ import main
  File &quot;{{storeDir}}/lib/python3.14/site-packages/ipaclient/__main__.py&quot;, line 7, in &lt;module&gt;
    from ipalib import api, cli
  File &quot;{{storeDir}}/lib/python3.14/site-packages/ipalib/__init__.py&quot;, line 884, in &lt;module&gt;
    from ipapython.version import VERSION as __version__
  File &quot;{{storeDir}}/lib/python3.14/site-packages/ipapython/version.py&quot;, line 20, in &lt;module&gt;
    from pkg_resources import parse_version
ModuleNotFoundError: No module named &#x27;pkg_resources&#x27;</pre>
