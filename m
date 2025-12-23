From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "fetchgit: take `postCheckout` to allow gathering revision and commit metadata without leaving `.git`"
Date: Tue, 23 Dec 2025 17:04:31 +0000
Message-ID: <473619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473619
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#465497 due to incomplete backward compatibility for tag fetching which seemed intended.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/473619
base-commit: 0430acab84a83184c8685b7d715910489c8f9557
