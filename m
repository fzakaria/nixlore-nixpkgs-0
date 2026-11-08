From: "newworldba" <newworldba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] voiceio: init at 1.17.2
Date: Sun, 08 Nov 2026 17:45:59 +0000
Message-ID: <585022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585022
X-GitHub-Login: newworldba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add [voiceio](https://github.com/Hugo0/voiceio), an offline voice dictation application for Linux that uses faster-whisper for local speech recognition.

- Based on the upstream  from the voiceio repository
- MIT licensed
- Linux-only (uses IBus, wl-clipboard, X11 tools)

## Note

The source hash needs verification — the upstream nix files are marked as unbuilt. CI feedback on the hash would be appreciated.

## Things done

- [x] Made sure package name matches the by-name directory
- [x] Fits [](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md)
- [ ] Built on NixOS (no local nix toolchain available)
- [x] Tested basic functionality of similar builds

---
GitHub: https://github.com/NixOS/nixpkgs/pull/585022
base-commit: 1293e1edfbd772a090a2566867c99cc419a15283
