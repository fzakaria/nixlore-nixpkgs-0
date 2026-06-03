From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lk-jwt-service: 0.4.4 -> 0.7.0
Date: Wed, 03 Jun 2026 14:40:42 +0000
Message-ID: <527590.patch.862848d374d1@nixpkgs.nixlore.dev>
In-Reply-To: <527590@nixpkgs.nixlore.dev>
References: <527590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527590/commits/862848d374d1e8c91f2d01e4d1b62fbd50bb27f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lk/lk-jwt-service/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lk/lk-jwt-service/package.nix b/pkgs/by-name/lk/lk-jwt-service/package.nix
index 94bb93e10664..c4c2dc671024 100644
--- a/pkgs/by-name/lk/lk-jwt-service/package.nix
+++ b/pkgs/by-name/lk/lk-jwt-service/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "lk-jwt-service";
-  version = "0.4.4";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "element-hq";
     repo = "lk-jwt-service";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BwFcknSXC3uZfSlS0a420/WpUn/ji2m9x65zKi3bumE=";
+    hash = "sha256-uygFVEr0abUux04ShDitYpQJIy4vm0ysDvDtKQiMG1E=";
   };
 
-  vendorHash = "sha256-1D04GhXhGrOcRn8G+xY+3XEdgUBSWHis4DiKQ4gGNDw=";
+  vendorHash = null;
 
   passthru.tests = nixosTests.lk-jwt-service;
 
