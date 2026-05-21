From: "beeelias" <beeelias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] antigravity-cli: init at 1.0.1
Date: Thu, 21 May 2026 23:55:15 +0000
Message-ID: <522841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522841
X-GitHub-Login: beeelias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

- Adds `antigravity-cli` package at version 1.0.1 — Google's new agentic development platform CLI (successor to Gemini CLI), announced at Google I/O 2026
- Packages prebuilt binaries for x86_64-linux, aarch64-linux, x86_64-darwin, aarch64-darwin
- Uses `autoPatchelfHook` on Linux to patch the dynamically-linked Go binary (glibc dependencies)
- Installs the binary as `antigravity` with an `agy` symlink (both names are in common use)

## Context

Google Antigravity CLI brings multi-step reasoning, multi-file editing, tool calling, and persistent history to the terminal. It was [released on May 19, 2026](https://developers.googleblog.com/an-important-update-transitioning-gemini-cli-to-antigravity-cli/) as the successor to Gemini CLI.

The existing `antigravity` package in nixpkgs is for the desktop app. This is the standalone CLI tool, distributed separately.

Download URLs and SHA-512 hashes are sourced from the official auto-updater manifests at `antigravity-cli-auto-updater-974169037036.us-central1.run.app`.

## Things done

- [x] Built on x86_64-linux
- [x] Tested on aarch64-linux
- [x] Tested on x86_64-darwin
- [x] Tested on aarch64-darwin
- [x] `meta.mainProgram` set to `antigravity`
- [x] `meta.sourceProvenance` set to `binaryNativeCode`
- [x] `meta.license` set to `unfree`

## Notes for maintainers

- The `maintainers` list is empty — happy to add myself or another volunteer
- The build ID `5826024320139264` is part of the download URL versioning scheme used by Google's release infrastructure

---
GitHub: https://github.com/NixOS/nixpkgs/pull/522841
base-commit: cc53fdd4f6d8cceb6c982de64e54705344edd73d
