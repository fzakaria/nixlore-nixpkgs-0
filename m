From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.types-deprecated: 1.3.1.20251101 -> 1.3.1.20260520
Date: Wed, 10 Jun 2026 21:59:47 +0000
Message-ID: <530505.c4675022749@nixpkgs.nixlore.dev>
In-Reply-To: <530505@nixpkgs.nixlore.dev>
References: <530505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530505#issuecomment-4675022749
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 530505`
Commit: `e0c2076f7791a85d908a022918eb98f00056a3eb`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- fittrackee
- python314Packages.swh-export

  :white_check_mark: 45 packages built:

- calibre-web
- dnsrecon
- frigate
- gitingest (python313Packages.gitingest)
- irrd
- libretranslate (python313Packages.libretranslate)
- octoprint
- python313Packages.argilla
- python313Packages.coredis
- python313Packages.flask-limiter
- python313Packages.limits
- python313Packages.slowapi
- python313Packages.standardwebhooks
- python313Packages.swh-auth
- python313Packages.swh-core
- python313Packages.swh-export
- python313Packages.swh-journal
- python313Packages.swh-model
- python313Packages.swh-objstorage
- python313Packages.swh-scanner
- python313Packages.swh-scheduler
- python313Packages.swh-storage
- python313Packages.swh-web-client
- python313Packages.types-deprecated
- python314Packages.argilla
- python314Packages.coredis
- python314Packages.flask-limiter
- python314Packages.gitingest
- python314Packages.limits
- python314Packages.slowapi
- python314Packages.standardwebhooks
- python314Packages.swh-auth
- python314Packages.swh-core
- python314Packages.swh-journal
- python314Packages.swh-model
- python314Packages.swh-objstorage
- python314Packages.swh-scanner
- python314Packages.swh-scheduler
- python314Packages.swh-storage
- python314Packages.swh-web-client
- python314Packages.types-deprecated
- qbit-manage
- swh
- theharvester
- weblate

---

fittrackee
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built fittrackee-0.11.2-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/fittrackee-0.11.2...OK
Repacking wheel as ./fittrackee-0.11.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for fittrackee-0.11.2-py3-none-any.whl
  - dramatiq&lt;2.0.0,&gt;=1.15.0 not satisfied by version 2.0.1
  - staticmap3&lt;0.2.0,&gt;=0.1.0 not satisfied by version 0.2.0</pre>

python314Packages.swh-export
<pre>Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 1.11.7
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

Traceback (most recent call last):
  File &quot;/nix/store/91insdcxgjldd15qhiahnkkddn4ahzvd-python3.14-pyproject-hooks-1.2.0/lib/python3.14/site-packages/pyproject_hooks/_impl.py&quot;, line 402, in _call_hook
    raise BackendUnavailable(
    ...&lt;4 lines&gt;...
    )
pyproject_hooks._impl.BackendUnavailable: Cannot import &#x27;setuptools.build_meta&#x27;

ERROR Backend &#x27;setuptools.build_meta&#x27; is not available.</pre>
