From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ocrmypdf: 16.13.0 -> 17.0.1
Date: Sun, 01 Feb 2026 09:54:31 +0000
Message-ID: <485418.c3830759480@nixpkgs.nixlore.dev>
In-Reply-To: <485418@nixpkgs.nixlore.dev>
References: <485418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485418#issuecomment-3830759480
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 485418`
Commit: `2effa848c0152dbc35e8dc31c4dd1a635b59cfa3`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- paperless-ngx
- paperless-ngx.dist

  :white_check_mark: 4 packages built:

- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- python314Packages.ocrmypdf
- python314Packages.ocrmypdf.dist

---

Error logs: `x86_64-linux`

paperless-ngx
<pre>source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/uv.lock&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

Traceback (most recent call last):
  File &quot;/nix/store/nkjhqwp51pa9pvn42nvkpvx24zjhfkas-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_impl.py&quot;, line 402, in _call_hook
    raise BackendUnavailable(
    ...&lt;4 lines&gt;...
    )
pyproject_hooks._impl.BackendUnavailable: Cannot import &#x27;setuptools.build_meta&#x27;

ERROR Backend &#x27;setuptools.build_meta:__legacy__&#x27; is not available.</pre>
