From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apprise: 1.13.0 -> 2.1.0
Date: Fri, 06 Nov 2026 20:39:32 +0000
Message-ID: <583950.c6694986773@nixpkgs.nixlore.dev>
In-Reply-To: <583950@nixpkgs.nixlore.dev>
References: <583950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583950#issuecomment-6694986773
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 583950`
Commit: `46cd662e0c861e82cc09cc957fb9fcd93ed38668`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- pinchflat

  ❌ 4 packages failed to build:

- prefect
- python313Packages.prefect
- python314Packages.prefect
- unifi-protect-backup

  ✅ 17 packages built:

- apprise
- moonraker
- nemorosa
- healthchecks
- python313Packages.apprise
- borgmatic
- python314Packages.apprise
- changedetection-io
- sabnzbd
- mealie
- prometheus-borgmatic-exporter
- shelfmark
- tdarr
- tdarr-server
- pinchflat-ngx
- tests.home-assistant-components.apprise
- tdarr-node

---

prefect
<pre>Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
[ERROR   ] versioningit: NotVCSError: /build/source is not in a Git repository
Successfully built prefect-3.9.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/prefect-3.9.0...OK
Repacking wheel as ./prefect-3.9.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for prefect-3.9.0-py3-none-any.whl
  - apprise&lt;2.0.0,&gt;=1.13.0 not satisfied by version 2.1.0</pre>

unifi-protect-backup
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built unifi_protect_backup-0.11.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/unifi_protect_backup-0.11.0...OK
Repacking wheel as ./unifi_protect_backup-0.11.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for unifi_protect_backup-0.11.0-py3-none-any.whl
  - apprise&lt;2.0.0,&gt;=1.5.0 not satisfied by version 2.1.0</pre>
