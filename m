From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud-talk-desktop: 2.3.2 -> 2.3.3
Date: Sat, 17 Oct 2026 09:52:27 +0000
Message-ID: <575197.patch.a183a6e62e5d@nixpkgs.nixlore.dev>
In-Reply-To: <575197@nixpkgs.nixlore.dev>
References: <575197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575197/commits/a183a6e62e5dea2ffa7efff9b2f440aa1edb17c4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nextcloud-talk-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
index 45bbf6859007..23ed767ee8fc 100644
--- a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
+++ b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
@@ -33,11 +33,11 @@
 }:
 let
   pname = "nextcloud-talk-desktop";
-  version = "2.3.2"; # Ensure both hashes (Linux and Darwin) are updated!
+  version = "2.3.3"; # Ensure both hashes (Linux and Darwin) are updated!
 
   hashes = {
-    linux = "sha256-F1PIsiMd+Ve9SX31PRB9D+cbsPZzJof6Yvq70CeqCm4=";
-    darwin = "sha256-0/Q6ybJFMxIguwppAwXVylyevdRqcK1xrI/dpwrFhmA=";
+    linux = "sha256-grBgBV1kcovdEKzNOOMlqC9DKmxXDI1HiZiBwJLdTe0=";
+    darwin = "sha256-IPN8LBmfeY4SlXodYc8YzNEM9x3DXlnGhTlV2iNEdtQ=";
   };
 
   # Only x86_64-linux is supported with Darwin support being universal
