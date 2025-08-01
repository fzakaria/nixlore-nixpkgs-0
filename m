From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams-for-linux: 2.1.0 -> 2.1.4
Date: Fri, 01 Aug 2025 16:50:18 +0000
Message-ID: <430161.c3145180809@nixpkgs.nixlore.dev>
In-Reply-To: <430161@nixpkgs.nixlore.dev>
References: <430161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430161#issuecomment-3145180809
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 430161`
Commit: `c0acd7ec1576b37446451f9618bdf428be0dc3aa`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- teams-for-linux

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- teams-for-linux

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- teams-for-linux

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- teams-for-linux

---

Error logs: `aarch64-darwin`

teams-for-linux
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
  • electron-builder  version=26.0.19 os=24.6.0
  • artifacts will be published if draft release exists  reason=CI detected
  • loaded configuration  file=package.json ("build" field)
  • writing effective config  file=dist/builder-effective-config.yaml
  • executing @electron/rebuild  electronVersion=37.2.4 arch=arm64 buildFromSource=false appDir=./
  • installing native dependencies  arch=arm64
  • completed installing native dependencies
  • packaging       platform=darwin arch=arm64 electron=37.2.4 appOutDir=dist/mac-arm64
  • using custom unpacked Electron distribution  electronDist=electron-dist
  • copying unpacked Electron  source=/private/tmp/nix-build-teams-for-linux-2.1.3.drv-0/source/electron-dist/Electron.app destination=/private/tmp/nix-build-teams-for-linux-2.1.3.drv-0/source/dist/mac-arm64/Electron.app
  • falling back to ad-hoc signature for macOS application code signing
  • signing         file=dist/mac-arm64/teams-for-linux.app platform=darwin type=distribution identityName=- identityHash=none provisioningProfile=none
  ⨯ spawn codesign ENOENT  failedTask=build stackTrace=Error: spawn codesign ENOENT
    at Process.ChildProcess._handle.onexit (node:internal/child_process:285:19)
    at onErrorNT (node:internal/child_process:483:16)
    at processTicksAndRejections (node:internal/process/task_queues:90:21)</pre>
