From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kics: 2.1.21 -> 2.2.2
Date: Thu, 17 Sep 2026 14:14:14 +0000
Message-ID: <564222.patch.d0135d6ee889@nixpkgs.nixlore.dev>
In-Reply-To: <564222@nixpkgs.nixlore.dev>
References: <564222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564222/commits/d0135d6ee889522aa0b8c3875f5f5553dd472147
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kics/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ki/kics/package.nix b/pkgs/by-name/ki/kics/package.nix
index cf95f040d403..0f951390e460 100644
--- a/pkgs/by-name/ki/kics/package.nix
+++ b/pkgs/by-name/ki/kics/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "kics";
-  version = "2.1.21";
+  version = "2.2.2";
 
   src = fetchFromGitHub {
     owner = "Checkmarx";
     repo = "kics";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dVgUHsUX2xgO9HGhBFid7s8T+2Ky4R/jB8/dNR3jQ/4=";
+    hash = "sha256-K9qtnWesxPShtDD1I7MXiF8ff5HGkVGYqzCvI7nGNZo=";
   };
 
-  vendorHash = "sha256-+/M0pIEr8SFjIlL6wCAy6c0X3cL4djRT3fQNy+PdfGs=";
+  vendorHash = "sha256-4oBKwlTrlt5U7fLA6hxsOxXUJ+8tEkXSXJPC26QER8E=";
 
   subPackages = [ "cmd/console" ];
 
