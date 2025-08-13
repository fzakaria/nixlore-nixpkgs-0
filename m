From: "libewa" <libewa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: arduino-ide: Build from source
Date: Wed, 13 Aug 2025 08:56:29 +0000
Message-ID: <433319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433319
X-GitHub-Login: libewa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Arduino IDE (v2) is currently "built" by extracting the official AppImage. That, however, has been broken since at least June/July, with no comment from the maintainers (see nixos/nixpkgs#421018 and arduino/arduino-ide#2750).
Building from source would make us less dependent on upstream CI and make builds more transparent.

Arduino provides official building instructions at <https://github.com/arduino/arduino-ide/blob/main/docs/development.md>, but they are centered on building while developing, not packaging.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/433319
