From: "bindusara-reddy" <bindusara-reddy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] quill-linux: init at 0.2.0
Date: Sat, 08 Aug 2026 10:54:17 +0000
Message-ID: <550454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550454
X-GitHub-Login: bindusara-reddy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

New package: **quill-linux 0.1.0** — a minimal local meeting recorder and transcriber for Linux.

Records microphone and system audio as two separate tracks via PipeWire's PulseAudio layer, transcribes both locally with NVIDIA Parakeet TDT 0.6B v3 through whisper.cpp's `parakeet-cli` (packaged `whisper-cpp` ≥ 1.9.2 ships it), and writes a speaker-tagged me/them transcript. Audio is deleted after successful transcription. GPU transcription via `.override { whisper-cpp = whisper-cpp-vulkan; }`.

Linux counterpart of [digimata/quill](https://github.com/digimata/quill) (macOS). Upstream: https://github.com/bindusara-reddy/quill-linux

Includes a `maintainers: add bindusara-reddy` commit (first contribution).

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html#conf-sandbox))
- Tested, as applicable:
  - [x] Ran the binary (`quill doctor`) from the built output
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/550454
base-commit: 04e7e4845130b0213239718d494f20a32f670400
