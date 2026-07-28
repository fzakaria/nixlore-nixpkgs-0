From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.confuse: 2.2.0 -> 2.2.1
Date: Tue, 28 Jul 2026 09:27:07 +0000
Message-ID: <546243.c5102345052@nixpkgs.nixlore.dev>
In-Reply-To: <546243@nixpkgs.nixlore.dev>
References: <546243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546243#issuecomment-5102345052
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 546243`
Commit: `0c8fc6b6827dffa2d8c4a387f77dc93516dccb44`

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.beets-audible
- python313Packages.beets-filetote
- python314Packages.beets-audible
- python314Packages.beets-filetote

  :white_check_mark: 18 packages built:

- beets
- beets-minimal
- python313Packages.beetcamp
- python313Packages.beets
- python313Packages.beets-alternatives
- python313Packages.beets-importreplace
- python313Packages.beets-minimal
- python313Packages.beets-ytimport
- python313Packages.confuse
- python314Packages.beetcamp
- python314Packages.beets
- python314Packages.beets-alternatives
- python314Packages.beets-importreplace
- python314Packages.beets-minimal
- python314Packages.beets-ytimport
- python314Packages.confuse
- redlist
- supergee

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python313Packages.beets-audible
- python313Packages.beets-filetote
- python314Packages.beets-audible
- python314Packages.beets-filetote

  :white_check_mark: 17 packages built:

- beets
- beets-minimal
- python313Packages.beetcamp
- python313Packages.beets
- python313Packages.beets-alternatives
- python313Packages.beets-importreplace
- python313Packages.beets-minimal
- python313Packages.beets-ytimport
- python313Packages.confuse
- python314Packages.beetcamp
- python314Packages.beets
- python314Packages.beets-alternatives
- python314Packages.beets-importreplace
- python314Packages.beets-minimal
- python314Packages.beets-ytimport
- python314Packages.confuse
- redlist

---

python313Packages.beets-audible
<pre>Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/cddaj9mmrgphyl2xb7j679pd5vsnc1sf-source
source root is source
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

ERROR Unmet dependencies (checked against /nix/store/vw3dn0k4igsk4gvddknhg5c3na3ypbh4-python3-3.13.14/bin/python3.13):
        uv_build&lt;0.11.0,&gt;=0.10.0
                wanted: &lt;0.11.0,&gt;=0.10.0
                found: 0.11.28</pre>

python314Packages.beets-audible
<pre>Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/cddaj9mmrgphyl2xb7j679pd5vsnc1sf-source
source root is source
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

ERROR Unmet dependencies (checked against /nix/store/ymm5c1kb7p2r6331bgcdxijayqhcbvqy-python3-3.14.6/bin/python3.14):
        uv_build&lt;0.11.0,&gt;=0.10.0
                wanted: &lt;0.11.0,&gt;=0.10.0
                found: 0.11.28</pre>

---

python313Packages.beets-audible
<pre>Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/cddaj9mmrgphyl2xb7j679pd5vsnc1sf-source
source root is source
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

ERROR Unmet dependencies (checked against /nix/store/rry0klmcnwx2jg493w5li2p7i8q8zpdp-python3-3.13.14/bin/python3.13):
        uv_build&lt;0.11.0,&gt;=0.10.0
                wanted: &lt;0.11.0,&gt;=0.10.0
                found: 0.11.28</pre>

python314Packages.beets-audible
<pre>Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/cddaj9mmrgphyl2xb7j679pd5vsnc1sf-source
source root is source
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

ERROR Unmet dependencies (checked against /nix/store/0788rbnl2p558jnyjlm2s2f9r5sxpq3h-python3-3.14.6/bin/python3.14):
        uv_build&lt;0.11.0,&gt;=0.10.0
                wanted: &lt;0.11.0,&gt;=0.10.0
                found: 0.11.28</pre>
