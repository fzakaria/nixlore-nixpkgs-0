From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kin-openapi: 0.153.0 -> 0.154.0
Date: Wed, 09 Dec 2026 20:41:29 +0000
Message-ID: <600012.patch.3f1ccfe4420e@nixpkgs.nixlore.dev>
In-Reply-To: <600012@nixpkgs.nixlore.dev>
References: <600012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600012/commits/3f1ccfe4420ea62c29b47e96fd490c73e6da713d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kin-openapi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ki/kin-openapi/package.nix b/pkgs/by-name/ki/kin-openapi/package.nix
index cce5e60ec219..c87246f22632 100644
--- a/pkgs/by-name/ki/kin-openapi/package.nix
+++ b/pkgs/by-name/ki/kin-openapi/package.nix
@@ -5,14 +5,14 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "kin-openapi";
-  version = "0.153.0";
-  vendorHash = "sha256-JBI8l/nFkLXWGUekvvTJBhbur2f4qcEpNBxN2E5cuEs=";
+  version = "0.154.0";
+  vendorHash = "sha256-zN32suHSSjG1HNgCp6Ks331wFX1VzskeVTDaR39sRD0=";
 
   src = fetchFromGitHub {
     owner = "getkin";
     repo = "kin-openapi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/+6UYZxw/yp0iVbOMAg22hpd9fB90robvM68OPfwtWQ=";
+    hash = "sha256-jwohVy6/wR0gxHIRiaOYOe9YHqd2Vi/606RRYT8uyN4=";
   };
 
   checkFlags =
