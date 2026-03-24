From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "[Backport release-25.11] opensmtpd-filter-dkimsign: fix libexec path inconsistency"
Date: Tue, 24 Mar 2026 21:34:01 +0000
Message-ID: <503163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503163
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#497807

Breaks someone's server (https://github.com/NixOS/nixpkgs/pull/497807#issuecomment-4120763696), not certain why, especially since the reporter gave no details whatsoever. @alemonmk do you know why? If not we can just merge this (or a revert against unstable, if that's broken too) and then apply a fixed version later.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/503163
base-commit: 90baf7e44390396e3ddf7e0ce83bd6b687409ff5
