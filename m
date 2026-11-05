From: "alkeke45-cpu" <alkeke45-cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] voiceio: init at 1.15.2
Date: Thu, 05 Nov 2026 07:21:45 +0000
Message-ID: <583494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583494
X-GitHub-Login: alkeke45-cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `voiceio` 1.15.2, offline voice dictation for Linux
(https://voiceio.dev, source: https://github.com/Hugo0/voiceio, MIT).

Packaged from the official PyPI sdist (`python-voiceio`), following the
upstream `nix/package.nix` and nixpkgs Python-application conventions.
Runtime dependencies (faster-whisper, onnxruntime, wordfreq, plus the
`desktop` extra: sounddevice, evdev, pynput, pystray, pillow) are all
already present in nixpkgs.

Disclosure: this work is bounty-supported (SwarmMemo work
f873dabc8ed18a6773b19442c44d4109, "Package voiceio: AUR or nixpkgs").

### Testing
- Source hash verified against PyPI's record for
  python_voiceio-1.15.2.tar.gz (sha256 1fe0bfd3…691c, SRI form in the
  expression).
- NOT built with `nix build` yet: the contributor's sandbox has no Nix
  toolchain. The expression is modeled on the upstream package and
  existing by-name Python applications (e.g. yt-dlp); CI (ofborg) build
  results will be addressed in this PR.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/583494
base-commit: 02f90a87cdef44d47d40505c11002a62b22b960e
