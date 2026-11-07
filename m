From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apprise: 1.13.0 -> 2.1.0
Date: Sat, 07 Nov 2026 09:34:41 +0000
Message-ID: <583950.c6705117958@nixpkgs.nixlore.dev>
In-Reply-To: <583950@nixpkgs.nixlore.dev>
References: <583950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583950#issuecomment-6705117958
X-GitHub-Login: fabaff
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

- python314Packages.prefect
- prefect
- python313Packages.prefect
- unifi-protect-backup

  ✅ 17 packages built:

- apprise
- python314Packages.apprise
- python313Packages.apprise
- moonraker
- sabnzbd
- healthchecks
- nemorosa
- tests.home-assistant-components.apprise
- shelfmark
- borgmatic
- prometheus-borgmatic-exporter
- tdarr
- changedetection-io
- tdarr-server
- pinchflat-ngx
- mealie
- tdarr-node

---

python314Packages.prefect
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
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
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for prefect-3.9.0-py3-none-any.whl
  - apprise&lt;2.0.0,&gt;=1.13.0 not satisfied by version 2.1.0</pre>

unifi-protect-backup
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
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
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for unifi_protect_backup-0.11.0-py3-none-any.whl
  - apprise&lt;2.0.0,&gt;=1.5.0 not satisfied by version 2.1.0</pre>
