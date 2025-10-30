From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ente-desktop: 1.7.14 -> 1.7.15, mark as broken on darwin
Date: Thu, 30 Oct 2025 00:52:57 +0000
Message-ID: <456852.c3465719261@nixpkgs.nixlore.dev>
In-Reply-To: <456852@nixpkgs.nixlore.dev>
References: <456852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456852#issuecomment-3465719261
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 456852`
Commit: [`646efb1ea56deec9862cc5347644684ce8ad0b7d`](https://github.com/NixOS/nixpkgs/commit/646efb1ea56deec9862cc5347644684ce8ad0b7d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/646efb1ea56deec9862cc5347644684ce8ad0b7d..pull/456852/head))
Merge: [`4cb74dea5fcea7e64e8d020881c84fbabae2f4cf`](https://github.com/NixOS/nixpkgs/commit/4cb74dea5fcea7e64e8d020881c84fbabae2f4cf)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18926135003

---
### `x86_64-darwin` (sandbox = false)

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

cp: missing destination file operand after &#x27;/nix/store/q6lp710n4c6l7qa4czjvxi1adjrkvc2f-ente-desktop-1.7.15/share/ente-desktop&#x27;
Try &#x27;cp --help&#x27; for more information.</pre>

---
### `aarch64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- ente-desktop

---

Error logs: `aarch64-darwin`

ente-desktop
<pre>  • loaded configuration  file=/nix/build/nix-6778-437383928/source/desktop/electron-builder.yml
  • writing effective config  file=dist/builder-effective-config.yaml
  • executing @electron/rebuild  electronVersion=38.4.0 arch=arm64 buildFromSource=false appDir=./
  • installing native dependencies  arch=arm64
  • completed installing native dependencies
  • packaging       platform=darwin arch=arm64 electron=38.4.0 appOutDir=dist/mac-arm64
  • custom electronDist provided but no zip found; assuming unpacked electron directory.  electronDist=electron_dist expectedFile=electron-v38.4.0-darwin-arm64.zip
  • copying Electron  source=/nix/build/nix-6778-437383928/source/desktop/electron_dist/Electron.app destination=/nix/build/nix-6778-437383928/source/desktop/dist/mac-arm64/Electron.app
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
