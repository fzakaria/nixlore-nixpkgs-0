From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: 15.2.2 -> 16.2.1
Date: Sat, 18 Oct 2025 05:08:19 +0000
Message-ID: <453079.c3417815006@nixpkgs.nixlore.dev>
In-Reply-To: <453079@nixpkgs.nixlore.dev>
References: <453079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453079#issuecomment-3417815006
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453079`
Commit: [`d898cb2379316e2ab3499a62ee9052e8d0a4d0d6`](https://github.com/NixOS/nixpkgs/commit/d898cb2379316e2ab3499a62ee9052e8d0a4d0d6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d898cb2379316e2ab3499a62ee9052e8d0a4d0d6..pull/453079/head))
Merge: [`576a04114c7df20d14591bf2d53d81110a84977d`](https://github.com/NixOS/nixpkgs/commit/576a04114c7df20d14591bf2d53d81110a84977d)

Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/18610560417

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-453079-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/833jx10cqcvj47wkgxnfbijdzr40wa2h-super-productivity-16.0.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-453079-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/0pk0l8zrl80aivffnmyq09fb81xw97q2-super-productivity-16.0.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-453079-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/b0kfx4l5lik5rjq1piz7wfz8l03bjddm-super-productivity-16.0.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-453079-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  '
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- super-productivity

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- super-productivity

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- super-productivity

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- super-productivity

---

Error logs: `aarch64-darwin`

super-productivity
<pre>
&gt; superProductivity@16.0.0 electron:build
&gt; tsc -p electron/tsconfig.electron.json

  • electron-builder  version=26.1.0 os=24.6.0
  • artifacts will be published if draft release exists  reason=CI detected
  • loaded configuration  file=/nix/build/nix-4707-4025115326/source/electron-builder.yaml
  • writing effective config  file=.tmp/app-builds/builder-effective-config.yaml
  • executing @electron/rebuild  electronVersion=38.2.2 arch=arm64 buildFromSource=false appDir=./
  • installing native dependencies  arch=arm64
  • completed installing native dependencies
  • packaging       platform=darwin arch=arm64 electron=38.2.2 appOutDir=.tmp/app-builds/mac-arm64
  • using custom unpacked Electron distribution  electronDist=electron-dist
  • copying unpacked Electron  source=/nix/build/nix-4707-4025115326/source/electron-dist/Electron.app destination=/nix/build/nix-4707-4025115326/source/.tmp/app-builds/mac-arm64/Electron.app
  • falling back to ad-hoc signature for macOS application code signing
  • signing         file=.tmp/app-builds/mac-arm64/Super Productivity.app platform=darwin type=distribution identityName=- identityHash=none provisioningProfile=embedded.provisionprofile
  ⨯ spawn security ENOENT  failedTask=build stackTrace=Error: spawn security ENOENT
    at Process.ChildProcess._handle.onexit (node:internal/child_process:285:19)
    at onErrorNT (node:internal/child_process:483:16)
    at processTicksAndRejections (node:internal/process/task_queues:90:21)</pre>
