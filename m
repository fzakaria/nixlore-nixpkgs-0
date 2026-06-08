From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: remove usage of CSC_IDENTITY_AUTO_DISCOVERY
Date: Mon, 08 Jun 2026 20:02:10 +0000
Message-ID: <523621.c4652964484@nixpkgs.nixlore.dev>
In-Reply-To: <523621@nixpkgs.nixlore.dev>
References: <523621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523621#issuecomment-4652964484
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 523621`
Commit: `144b6ca3a6c9a6a3d1846216b5db684ebce02a88`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- bitwarden-desktop

  :white_check_mark: 11 packages built:

- gridtracker2
- kando
- mqtt-explorer
- pandoc-drawio-filter
- drawio
- drawio-headless
- super-productivity
- teams-for-linux
- python313Packages.mkdocs-drawio-exporter
- python314Packages.mkdocs-drawio-exporter
- voicevox

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- bitwarden-desktop

  :white_check_mark: 11 packages built:

- drawio
- kando
- mqtt-explorer
- pandoc-drawio-filter
- python313Packages.mkdocs-drawio-exporter
- python314Packages.mkdocs-drawio-exporter
- super-productivity
- teams-for-linux
- drawio-headless
- gridtracker2
- voicevox

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- bitwarden-desktop

  :x: 6 packages failed to build:

- drawio-headless
- pandoc-drawio-filter
- drawio
- python313Packages.mkdocs-drawio-exporter
- python314Packages.mkdocs-drawio-exporter
- super-productivity

  :white_check_mark: 7 packages built:

- gridtracker2
- kando
- mqtt-explorer
- opencode-desktop
- signal-desktop
- teams-for-linux
- voicevox

---

drawio
<pre>Flipping fuses for:  /nix/var/nix/builds/nix-14040-1255073275/source/dist/mac-arm64/draw.io.app
  • skipped macOS code signing  reason=identity explicitly is set to null
  • arm64 requires signing, but identity is set to null and signing is being skipped
Quick Look: setting up preview extension...
Quick Look: using viewer from /nix/var/nix/builds/nix-14040-1255073275/source/drawio/src/main/webapp/js/viewer-static.min.js
Quick Look: setup complete
Quick Look: no signing identity found, using ad-hoc signing
/bin/sh: codesign: command not found
  ⨯ Command failed: codesign -f -s &quot;-&quot; --entitlements &quot;/nix/var/nix/builds/nix-14040-1255073275/source/build/quicklook-entitlements.plist&quot; --options runtime &quot;/nix/var/nix/builds/nix-14040-1255073275/source/dist/mac-arm64/draw.io.app/Contents/PlugIns/PreviewExtension.appex&quot;  failedTask=build stackTrace=Error: Command failed: codesign -f -s &quot;-&quot; --entitlements &quot;/nix/var/nix/builds/nix-14040-1255073275/source/build/quicklook-entitlements.plist&quot; --options runtime &quot;/nix/var/nix/builds/nix-14040-1255073275/source/dist/mac-arm64/draw.io.app/Contents/PlugIns/PreviewExtension.appex&quot;
    at genericNodeError (node:internal/errors:985:15)
    at wrappedFn (node:internal/errors:539:14)
    at checkExecSyncError (node:child_process:925:11)
    at execSync (node:child_process:997:15)
    at signQuickLookExtension (file:///nix/var/nix/builds/nix-14040-1255073275/source/build/notarize.mjs:209:3)
    at notarizing (file:///nix/var/nix/builds/nix-14040-1255073275/source/build/notarize.mjs:235:3)
    at emitInternal (/nix/var/nix/builds/nix-14040-1255073275/source/node_modules/app-builder-lib/src/util/asyncEventEmitter.ts:61:31)
    at AsyncEventEmitter.emit (/nix/var/nix/builds/nix-14040-1255073275/source/node_modules/app-builder-lib/src/util/asyncEventEmitter.ts:68:26)
    at Packager.emitAfterSign (/nix/var/nix/builds/nix-14040-1255073275/source/node_modules/app-builder-lib/src/packager.ts:351:5)
    at MacPackager.doSignAfterPack (/nix/var/nix/builds/nix-14040-1255073275/source/node_modules/app-builder-lib/src/platformPackager.ts:443:7)
\</pre>

super-productivity
<pre>✅ procrastination-buster completed (1.2s)

📦 Processing sync-md...
  Building...
  ✅ Copied dist to assets (sync-md)
✅ sync-md completed (0.3s)

📦 Processing voice-reminder...
  ✅ Copied 3/3 files to assets
✅ voice-reminder completed (0.0s)

📦 Processing yesterday-tasks-plugin...
  ✅ Copied 4/4 files to assets
✅ yesterday-tasks-plugin completed (0.0s)

📊 Build Summary:
  Total packages: 15
  Successful: 15
  Total time: 17.0s
Assertion failed: (errno == EINTR), function uv__io_poll, file kqueue.c, line 279.</pre>
