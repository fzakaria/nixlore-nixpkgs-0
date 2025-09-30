From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.05] ente-desktop: 1.7.11 -> 1.7.14
Date: Tue, 30 Sep 2025 03:05:35 +0000
Message-ID: <447316.c3349768462@nixpkgs.nixlore.dev>
In-Reply-To: <447316@nixpkgs.nixlore.dev>
References: <447316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447316#issuecomment-3349768462
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 447316`
Commit: [`1d3002d9336da6fd4b4b370deb15ca660000cf3f`](https://github.com/NixOS/nixpkgs/commit/1d3002d9336da6fd4b4b370deb15ca660000cf3f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1d3002d9336da6fd4b4b370deb15ca660000cf3f..pull/447316/head))
Merge: [`0131594a5cbc23a7e75b53e8e718efe4dd88b483`](https://github.com/NixOS/nixpkgs/commit/0131594a5cbc23a7e75b53e8e718efe4dd88b483)

Logs: https://github.com/ToasterUwU/nixpkgs-review-gha/actions/runs/18116851287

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
<pre>WARNING: The convert command is deprecated in IMv7, use &quot;magick&quot; instead of &quot;convert&quot; or &quot;magick convert&quot;

WARNING: The convert command is deprecated in IMv7, use &quot;magick&quot; instead of &quot;convert&quot; or &quot;magick convert&quot;

WARNING: The convert command is deprecated in IMv7, use &quot;magick&quot; instead of &quot;convert&quot; or &quot;magick convert&quot;

WARNING: The convert command is deprecated in IMv7, use &quot;magick&quot; instead of &quot;convert&quot; or &quot;magick convert&quot;

WARNING: The convert command is deprecated in IMv7, use &quot;magick&quot; instead of &quot;convert&quot; or &quot;magick convert&quot;

WARNING: The convert command is deprecated in IMv7, use &quot;magick&quot; instead of &quot;convert&quot; or &quot;magick convert&quot;

WARNING: The convert command is deprecated in IMv7, use &quot;magick&quot; instead of &quot;convert&quot; or &quot;magick convert&quot;

WARNING: The convert command is deprecated in IMv7, use &quot;magick&quot; instead of &quot;convert&quot; or &quot;magick convert&quot;

WARNING: The convert command is deprecated in IMv7, use &quot;magick&quot; instead of &quot;convert&quot; or &quot;magick convert&quot;

cp: missing destination file operand after &#x27;/nix/store/0mjaag6z3jbgqh1j6i5pzkwm0hf29j5v-ente-desktop-1.7.14/share/ente-desktop&#x27;
Try &#x27;cp --help&#x27; for more information.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ente-desktop

---

Error logs: `aarch64-darwin`

ente-desktop
<pre>  • loaded configuration  file=/nix/build/nix-16938-3880056461/source/desktop/electron-builder.yml
  • writing effective config  file=dist/builder-effective-config.yaml
  • executing @electron/rebuild  electronVersion=37.5.1 arch=arm64 buildFromSource=false appDir=./
  • installing native dependencies  arch=arm64
  • completed installing native dependencies
  • packaging       platform=darwin arch=arm64 electron=37.5.1 appOutDir=dist/mac-arm64
  • custom electronDist provided but no zip found; assuming unpacked electron directory.  electronDist=electron_dist expectedFile=electron-v37.5.1-darwin-arm64.zip
  • copying Electron  source=/nix/build/nix-16938-3880056461/source/desktop/electron_dist/Electron.app destination=/nix/build/nix-16938-3880056461/source/desktop/dist/mac-arm64/Electron.app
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
