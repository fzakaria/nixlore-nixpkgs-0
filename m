From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "lib.licenses.helpers: handle string and list licenses correctly"
Date: Thu, 05 Nov 2026 17:49:28 +0000
Message-ID: <583700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583700
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#574361

This broke https://hydra.nixos.org/build/352067764 `nixpkgs.release-checks`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/583700
base-commit: 6df1f9af25d1bd18f393f81afa91aefd1c5f684a
