From: "Guy Boldon" <gb@guyboldon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] coolercontrol, nixos/coolercontrol: remove OPNA2608 from maintainers
Date: Wed, 21 Oct 2026 10:45:28 +0000
Message-ID: <576778.patch.100b83c80269@nixpkgs.nixlore.dev>
In-Reply-To: <576778@nixpkgs.nixlore.dev>
References: <576778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576778/commits/100b83c80269da7c9a479819b25a6e70cfe24f76
X-GitHub-Login: codifryed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/coolercontrol.nix           | 1 -
 pkgs/applications/system/coolercontrol/default.nix | 1 -
 2 files changed, 2 deletions(-)

diff --git a/nixos/modules/programs/coolercontrol.nix b/nixos/modules/programs/coolercontrol.nix
index 90ad9d8b7a86..e96c26026990 100644
--- a/nixos/modules/programs/coolercontrol.nix
+++ b/nixos/modules/programs/coolercontrol.nix
@@ -77,7 +77,6 @@ in
   );
 
   meta.maintainers = with lib.maintainers; [
-    OPNA2608
     codifryed
   ];
 }
diff --git a/pkgs/applications/system/coolercontrol/default.nix b/pkgs/applications/system/coolercontrol/default.nix
index b6659abbabc1..cf262f16492b 100644
--- a/pkgs/applications/system/coolercontrol/default.nix
+++ b/pkgs/applications/system/coolercontrol/default.nix
@@ -24,7 +24,6 @@ let
     ];
     maintainers = with lib.maintainers; [
       codifryed
-      OPNA2608
     ];
   };
 
