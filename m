From: "returnyx" <returnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] audacity: use ffmpeg 8
Date: Wed, 15 Jul 2026 05:59:40 +0000
Message-ID: <542089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542089
X-GitHub-Login: returnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Audacity is currently pinned to `ffmpeg_7`.

This pin was necessary when Audacity 3.7.5 did not support FFmpeg 8. Upstream has since added FFmpeg 8 support in:

- https://github.com/audacity/audacity/pull/9742

nixpkgs currently packages Audacity 3.7.8, so this switches the package to `ffmpeg_8`.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

- Tested:
  - [x] `nix build .#audacity`
  - [x] Launched Audacity locally

---
GitHub: https://github.com/NixOS/nixpkgs/pull/542089
base-commit: 6d7e4652efb6966312774d4926493195ae532f88
