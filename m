From: "beeelias" <beeelias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] spike-signalhound: init at 4.0.11
Date: Wed, 25 Feb 2026 23:56:51 +0000
Message-ID: <494195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494195
X-GitHub-Login: beeelias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

- Add `spike-signalhound` package (version 4.0.11)
- Add `beeelias` to maintainer list

[Spike](https://signalhound.com/spike/) is Signal Hound's spectrum analyzer software for controlling their RF test equipment on Linux. Supports BB60, SM200, SM435, and SP145 series spectrum analyzers over USB.

This is a proprietary binary package using `autoPatchelfHook` to patch the precompiled Ubuntu binaries. It bundles its own Qt 5.9.5, ICU 60, and SignalHound device API libraries. System libraries (Mesa, libusb, X11/XCB, PulseAudio, ALSA) are provided from nixpkgs.

The package also installs udev rules for non-root USB device access (vendor ID `2817`).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/494195
base-commit: b6d382296d58241135dfe09546baa82596656d00
