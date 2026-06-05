From: "nadja-y" <nadja-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lean4, leanPackages.lean4: fix darwin build
Date: Fri, 05 Jun 2026 03:18:37 +0000
Message-ID: <528202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528202
X-GitHub-Login: nadja-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lake 4.30.0 requires `libtool` on macOS. Fixes Hydra darwin failures since the 4.30.0 bump.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/528202
base-commit: b10396a109aa18102ffc2dc611fdab658656af79
