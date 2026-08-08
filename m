From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/21] kdePackages.kirigami: clean up
Date: Sat, 08 Aug 2026 20:22:28 +0000
Message-ID: <550592.patch.a44f0ab98a98@nixpkgs.nixlore.dev>
In-Reply-To: <550592@nixpkgs.nixlore.dev>
References: <550592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550592/commits/a44f0ab98a9891cc3bd1758cb2d16a92f6f70341
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/frameworks/kirigami/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/kde/frameworks/kirigami/default.nix b/pkgs/kde/frameworks/kirigami/default.nix
index 34528456ab94..9fc691c6d116 100644
--- a/pkgs/kde/frameworks/kirigami/default.nix
+++ b/pkgs/kde/frameworks/kirigami/default.nix
@@ -6,7 +6,6 @@
   qtdeclarative,
   qt5compat,
   qqc2-desktop-style,
-  fetchpatch,
 }:
 # Kirigami has a runtime dependency on qqc2-desktop-style,
 # which has a build time dependency on Kirigami.
