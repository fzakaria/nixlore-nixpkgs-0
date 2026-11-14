From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: Dropping systemd Patches
Date: Sat, 14 Nov 2026 12:47:27 +0000
Message-ID: <588151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/588151
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We want to drop as many patches from systemd as possible.

We do this to:

- Make maintaining systemd in NixOS easier
- Increase the speed of updates which is increasingly important to mitigate security issues
- More closely align with upstream (e.g. to make NixOS a default target in the systemd CI so that every change in systemd is automatically checked against NixOS)

This has been years in the making ([at least since 2020](https://github.com/NixOS/nixpkgs/issues/80038)) but we recently made larger strides in achieving it by removing ~15 patches.

## Open PRs

- #582670
- #588236
- #594575

## Closed PRs

- #488523
- #488508
- #491409
- #491802
- #508970
- #559314
- #559244

---
GitHub: https://github.com/NixOS/nixpkgs/issues/588151
