From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] include nixpkgs-unstable channel blockers in nixos-unstable channel blockers
Date: Sun, 09 Nov 2025 16:26:24 +0000
Message-ID: <460097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460097
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, the `unstable` attribute was explicitly removed since 2013 (commit 5c1f8cbc70cd) to avoid potential redundancy. However, including it ensures that  packages that block nixpkgs-unstable also block nixos-unstable.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/460097
base-commit: 8d2315e9f9eb8194fa64df8f09303f6332a19e06
