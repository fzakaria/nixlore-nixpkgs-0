From: "kazuyaroz" <kazuyaroz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] voiceio: init at 1.15.1
Date: Fri, 30 Oct 2026 22:38:05 +0000
Message-ID: <581164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581164
X-GitHub-Login: kazuyaroz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Adds `voiceio`: local, offline voice dictation for Linux. Hold a hotkey, speak, and the text appears at the cursor. Transcription runs on-device with faster-whisper — no account, no server, no telemetry. MIT licensed.

Upstream: https://github.com/Hugo0/voiceio

The derivation packages the PyPI sdist with the `desktop` extra (microphone capture, global hotkeys, tray icon); the `server`, `tts`, `train` and `sherpa` extras stay opt-in. It follows the structure of the upstream flake's `nix/package.nix`, adapted to nixpkgs conventions (fetchPypi source, quoted attribute names for the hyphenated Python dependencies).

This PR also adds `kazuya` as a maintainer (new contributor).

## Checklist

- Built on platform (ofborg will evaluate all platforms for this new package)
  - [ ] `x86_64-linux`
  - [ ] `aarch64-linux`
  - [ ] `x86_64-darwin`
  - [ ] `aarch64-darwin`
- [ ] Tested compilation of all pkgs that depend on this change using `nixpkgs-review` (none depend on it yet)
- [ ] Applied `treewide` label where applicable (N/A)
- [ ] Fetched `license` with `nixpkgs-lint`
- [ ] Fetched `description` with `nixpkgs-lint`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/581164
base-commit: fd1a0cb0c205bdf1e9ef10c0444ca20772268fcd
