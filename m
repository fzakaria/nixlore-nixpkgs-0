From: "gui-wf" <gui-wf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] auto-claude: init at 2.7.2
Date: Mon, 12 Jan 2026 17:14:00 +0000
Message-ID: <479428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479428
X-GitHub-Login: gui-wf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add Auto-Claude, an autonomous multi-agent coding framework powered by Claude AI.

- Homepage: https://github.com/AndyMik90/Auto-Claude
- License: AGPL-3.0

## Package

Uses `appimageTools.wrapType2` to wrap the official AppImage release (standard pattern for Electron apps).

## Testing

- [x] `nix-build -A auto-claude` succeeds
- [x] Application launches and GUI appears
- [x] Desktop file and icons install correctly

## Maintainer

Adding myself (gui-wf) as maintainer.

cc @gui-wf

---
GitHub: https://github.com/NixOS/nixpkgs/pull/479428
base-commit: 4f4b160a78a680e323c8d8ad58770da76dac7241
