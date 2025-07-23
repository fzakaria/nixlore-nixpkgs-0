From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-desktop: 1.7.11 -> 1.7.14
Date: Wed, 23 Jul 2025 09:30:38 +0000
Message-ID: <427695.c3106711449@nixpkgs.nixlore.dev>
In-Reply-To: <427695@nixpkgs.nixlore.dev>
References: <427695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427695#issuecomment-3106711449
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 427695`

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/16466653401

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-427695-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/5q9pxgv46z79cn0995p15jqv6mc43ipd-ente-desktop-1.7.14
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-427695-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/jxqjynirjhh4r6vhly80qp62q61jgn4j-ente-desktop-1.7.14
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ente-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ente-desktop

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ente-desktop

---

Error logs: `x86_64-darwin`

ente-desktop
<pre>WARNING: The convert command is deprecated in IMv7, use "magick" instead of "convert" or "magick convert"

WARNING: The convert command is deprecated in IMv7, use "magick" instead of "convert" or "magick convert"

WARNING: The convert command is deprecated in IMv7, use "magick" instead of "convert" or "magick convert"

WARNING: The convert command is deprecated in IMv7, use "magick" instead of "convert" or "magick convert"

WARNING: The convert command is deprecated in IMv7, use "magick" instead of "convert" or "magick convert"

WARNING: The convert command is deprecated in IMv7, use "magick" instead of "convert" or "magick convert"

WARNING: The convert command is deprecated in IMv7, use "magick" instead of "convert" or "magick convert"

WARNING: The convert command is deprecated in IMv7, use "magick" instead of "convert" or "magick convert"

WARNING: The convert command is deprecated in IMv7, use "magick" instead of "convert" or "magick convert"

cp: missing destination file operand after '/nix/store/npmd5h3mwb05nbkrrxcbdaqy2l8s1569-ente-desktop-1.7.14/share/ente-desktop'
Try 'cp --help' for more information.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ente-desktop

---

Error logs: `aarch64-darwin`

ente-desktop
<pre>  • loaded configuration  file=/nix/build/nix-build-ente-desktop-1.7.14.drv-0/source/desktop/electron-builder.yml
  • writing effective config  file=dist/builder-effective-config.yaml
  • executing @electron/rebuild  electronVersion=35.7.2 arch=arm64 buildFromSource=false appDir=./
  • installing native dependencies  arch=arm64
  • completed installing native dependencies
  • packaging       platform=darwin arch=arm64 electron=35.7.2 appOutDir=dist/mac-arm64
  • custom electronDist provided but no zip found; assuming unpacked electron directory.  electronDist=electron_dist expectedFile=electron-v35.7.2-darwin-arm64.zip
  • copying Electron  source=/nix/build/nix-build-ente-desktop-1.7.14.drv-0/source/desktop/electron_dist/Electron.app destination=/nix/build/nix-build-ente-desktop-1.7.14.drv-0/source/desktop/dist/mac-arm64/Electron.app
  • falling back to ad-hoc signature for macOS application code signing
  • signing         file=dist/mac-arm64/ente.app platform=darwin type=distribution identityName=- identityHash=none provisioningProfile=none
  • Above command failed, retrying 3 more times
  • Above command failed, retrying 3 more times
  • Above command failed, retrying 3 more times
  • Above command failed, retrying 3 more times
  ⨯ spawn codesign ENOENT  failedTask=build stackTrace=Error: spawn codesign ENOENT
    at Process.ChildProcess._handle.onexit (node:internal/child_process:285:19)
    at onErrorNT (node:internal/child_process:483:16)
    at processTicksAndRejections (node:internal/process/task_queues:90:21)
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.</pre>
