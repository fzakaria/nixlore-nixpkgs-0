From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "pkgs-lib/formats: Use .attrs.json where possible"
Date: Wed, 10 Jun 2026 06:29:11 +0000
Message-ID: <530238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530238
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#524404

See discussion on previous PR - breaks `generate null` for ~all affected formats.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/530238
base-commit: a7af24109c6885b8fd86e40281aed86369147de6
