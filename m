From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] snapper: add booxter as maintainer
Date: Sat, 24 Oct 2026 05:56:44 +0000
Message-ID: <578179.patch.bb77821f7fb4@nixpkgs.nixlore.dev>
In-Reply-To: <578179@nixpkgs.nixlore.dev>
References: <578179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578179/commits/bb77821f7fb4a95786b36172d92f4dea37dea70d
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/snapper.nix | 5 ++++-
 pkgs/by-name/sn/snapper/package.nix     | 2 +-
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
index f4a16f7a4894..ed4d2ca317bc 100644
--- a/nixos/modules/services/misc/snapper.nix
+++ b/nixos/modules/services/misc/snapper.nix
@@ -363,5 +363,8 @@ in
     }
   );
 
-  meta.maintainers = with lib.maintainers; [ Djabx ];
+  meta.maintainers = with lib.maintainers; [
+    Djabx
+    booxter
+  ];
 }
diff --git a/pkgs/by-name/sn/snapper/package.nix b/pkgs/by-name/sn/snapper/package.nix
index e101e4724349..34777bb613ea 100644
--- a/pkgs/by-name/sn/snapper/package.nix
+++ b/pkgs/by-name/sn/snapper/package.nix
@@ -99,7 +99,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "http://snapper.io";
     license = lib.licenses.gpl2Only;
     mainProgram = "snapper";
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.booxter ];
     platforms = lib.platforms.linux;
   };
 })
