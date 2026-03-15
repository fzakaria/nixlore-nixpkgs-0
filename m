From: "z1-0" <z1-0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/dms-greeter: skip invalid customThemeFile in preStart
Date: Sun, 15 Mar 2026 14:30:07 +0000
Message-ID: <500091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500091
X-GitHub-Login: z1-0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sync upstream changes：

https://github.com/AvengeMedia/DankMaterialShell/pull/1997/commits

Avoid attempting to copy a null/empty/missing customThemeFile path by validating the jq result and file existence before cp.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/500091
base-commit: d973d0d625a211122a39455d99cd0b12fea8096b
