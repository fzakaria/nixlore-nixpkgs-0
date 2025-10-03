From: "Andrea Ciceri" <andrea.ciceri@autistici.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/16] ncps: add aciceri as maintainer
Date: Fri, 03 Oct 2025 19:23:24 +0000
Message-ID: <448306.patch.4b971e4393ae@nixpkgs.nixlore.dev>
In-Reply-To: <448306@nixpkgs.nixlore.dev>
References: <448306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448306/commits/4b971e4393ae1471a8fe47c209452d01edfb5553
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ncps.nix | 5 ++++-
 pkgs/by-name/nc/ncps/package.nix           | 5 ++++-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/ncps.nix b/nixos/modules/services/networking/ncps.nix
index a9f16e022307..9a518ca07b61 100644
--- a/nixos/modules/services/networking/ncps.nix
+++ b/nixos/modules/services/networking/ncps.nix
@@ -341,5 +341,8 @@ in
     };
   };
 
-  meta.maintainers = with lib.maintainers; [ kalbasit ];
+  meta.maintainers = with lib.maintainers; [
+    kalbasit
+    aciceri
+  ];
 }
diff --git a/pkgs/by-name/nc/ncps/package.nix b/pkgs/by-name/nc/ncps/package.nix
index 2c2a1c8e18bd..01138fed0746 100644
--- a/pkgs/by-name/nc/ncps/package.nix
+++ b/pkgs/by-name/nc/ncps/package.nix
@@ -40,7 +40,10 @@ let
       homepage = "https://github.com/kalbasit/ncps";
       license = lib.licenses.mit;
       mainProgram = "ncps";
-      maintainers = [ lib.maintainers.kalbasit ];
+      maintainers = with lib.maintainers; [
+        kalbasit
+        aciceri
+      ];
     };
   };
 in
