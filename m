From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud-talk-desktop: 2.3.3 -> 2.3.5
Date: Sun, 22 Nov 2026 18:34:18 +0000
Message-ID: <591810.patch.9d4498d3f2a9@nixpkgs.nixlore.dev>
In-Reply-To: <591810@nixpkgs.nixlore.dev>
References: <591810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591810/commits/9d4498d3f2a9a58a248bb06b22de111cfdb5a16f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nextcloud-talk-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
index 23ed767ee8fc..57edacf03a22 100644
--- a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
+++ b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
@@ -33,11 +33,11 @@
 }:
 let
   pname = "nextcloud-talk-desktop";
-  version = "2.3.3"; # Ensure both hashes (Linux and Darwin) are updated!
+  version = "2.3.5"; # Ensure both hashes (Linux and Darwin) are updated!
 
   hashes = {
-    linux = "sha256-grBgBV1kcovdEKzNOOMlqC9DKmxXDI1HiZiBwJLdTe0=";
-    darwin = "sha256-IPN8LBmfeY4SlXodYc8YzNEM9x3DXlnGhTlV2iNEdtQ=";
+    linux = "sha256-NbaiCkt7Xay8M2/BV3iHQTDEeXLud5cHyDuOZYpE6rQ=";
+    darwin = "sha256-X8nNpT7X06lMwdnv5O4RUFqBx3a+G7TjQGLnB4FhOqM=";
   };
 
   # Only x86_64-linux is supported with Darwin support being universal
