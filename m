From: "niklasthorild" <niklasthorild@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qidi-studio: fix 2.05.01.52 hash
Date: Thu, 02 Apr 2026 14:15:21 +0000
Message-ID: <506024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506024
X-GitHub-Login: niklasthorild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

QIDI replaced the  release asset after the original version update landed, while keeping the same release tag and filename.

This updates the fixed-output hash to match the current upstream asset so that it installs again.

## Testing

- Built and tested on a desktop system
- Verified the current upstream AppImage hash matches this update

---
GitHub: https://github.com/NixOS/nixpkgs/pull/506024
base-commit: 6364d49f3d213daa7a50a00db08dc4926e456f3b
