From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongodb-compass: 1.49.14 -> 1.49.15
Date: Fri, 28 Aug 2026 23:08:18 +0000
Message-ID: <557540.patch.8f294b5c3d9f@nixpkgs.nixlore.dev>
In-Reply-To: <557540@nixpkgs.nixlore.dev>
References: <557540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557540/commits/8f294b5c3d9fecace00498ddf4970b50c04373cb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mongodb-compass/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mongodb-compass/package.nix b/pkgs/by-name/mo/mongodb-compass/package.nix
index fb80c1618fe3..31b2dbb68a42 100644
--- a/pkgs/by-name/mo/mongodb-compass/package.nix
+++ b/pkgs/by-name/mo/mongodb-compass/package.nix
@@ -52,7 +52,7 @@
 
 let
   pname = "mongodb-compass";
-  version = "1.49.14";
+  version = "1.49.15";
 
   selectSystem =
     attrs:
@@ -66,8 +66,8 @@ let
       }
     }";
     hash = selectSystem {
-      x86_64-linux = "sha256-PrpL72+fbCa/C0JpbxGiEBtAEoEvvZhy9FIkJhq0g0g=";
-      aarch64-darwin = "sha256-dW99BE4w9uzGGTNb47h4RuVrGlMi0b0dklAsV/6MY3g=";
+      x86_64-linux = "sha256-dYZHCW4wMCZ08vmlnOEx3MKy4XDomnSO7UCiNU5a2Vs=";
+      aarch64-darwin = "sha256-8kT0gmUrf8QGpKsKXOqJLU3yKPWmLsrKjkrOnM2knJo=";
     };
   };
 
