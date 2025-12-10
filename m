From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bugwarrior: 1.8.0 -> 2.0.0
Date: Wed, 10 Dec 2025 18:22:47 +0000
Message-ID: <465130.c3638398224@nixpkgs.nixlore.dev>
In-Reply-To: <465130@nixpkgs.nixlore.dev>
References: <465130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465130#issuecomment-3638398224
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 465130`
Commit: `1e32adafa927da4906717bf16ecb4f4e6882d4f4`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 2 packages failed to build:

- bugwarrior
- bugwarrior.dist

  :white_check_mark: 7 packages built:

- calcure
- calcure.dist
- nixpkgs-manual
- python312Packages.taskw
- python312Packages.taskw.dist
- python313Packages.taskw
- python313Packages.taskw.dist

---

Error logs: `x86_64-linux`

bugwarrior
<pre>    from importlib_metadata import entry_points
ModuleNotFoundError: No module named &#x27;importlib_metadata&#x27;
Did not find version 2.0.0 in the output of the command /nix/store/qrckm8n6h0mw0f1ydvaixpjngp0daqih-bugwarrior-2.0.0/bin/bugwarrior --version
Traceback (most recent call last):
  File &quot;{{storeDir}}/bin/.bugwarrior-wrapped&quot;, line 6, in &lt;module&gt;
    from bugwarrior import cli
  File &quot;{{storeDir}}/lib/python3.13/site-packages/bugwarrior/__init__.py&quot;, line 2, in &lt;module&gt;
    from bugwarrior.command import cli, pull, vault, uda
  File &quot;{{storeDir}}/lib/python3.13/site-packages/bugwarrior/command.py&quot;, line 11, in &lt;module&gt;
    from bugwarrior.config import get_keyring, get_config_path, load_config
  File &quot;{{storeDir}}/lib/python3.13/site-packages/bugwarrior/config/__init__.py&quot;, line 6, in &lt;module&gt;
    from .load import BUGWARRIORRC, get_config_path, load_config  # noqa: F401
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;{{storeDir}}/lib/python3.13/site-packages/bugwarrior/config/load.py&quot;, line 11, in &lt;module&gt;
    from . import schema
  File &quot;{{storeDir}}/lib/python3.13/site-packages/bugwarrior/config/schema.py&quot;, line 12, in &lt;module&gt;
    from bugwarrior.collect import get_service
  File &quot;{{storeDir}}/lib/python3.13/site-packages/bugwarrior/collect.py&quot;, line 6, in &lt;module&gt;
    from importlib_metadata import entry_points
ModuleNotFoundError: No module named &#x27;importlib_metadata&#x27;</pre>
