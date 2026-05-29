From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goarista: 0-unstable-2025-12-01 -> untagged-ac532b8620c4bd49962c-unstable-2026-09-27
Date: Fri, 29 May 2026 15:06:54 +0000
Message-ID: <525612.patch.58ea45c67b35@nixpkgs.nixlore.dev>
In-Reply-To: <525612@nixpkgs.nixlore.dev>
References: <525612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525612/commits/58ea45c67b3560f51734defde6c7ce19b0695565
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goarista/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/goarista/package.nix b/pkgs/by-name/go/goarista/package.nix
index a548cc334a10..8fab9564adc3 100644
--- a/pkgs/by-name/go/goarista/package.nix
+++ b/pkgs/by-name/go/goarista/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule {
   pname = "goarista";
-  version = "0-unstable-2025-12-01";
+  version = "untagged-ac532b8620c4bd49962c-unstable-2026-09-27";
 
   src = fetchFromGitHub {
     owner = "aristanetworks";
     repo = "goarista";
-    rev = "a373d7c9f0d9de57f4e1fcfe9adc868c7104f9cd";
-    hash = "sha256-WxMo2cMYsorJ2aYNc2DAjxXYLh2CHJqbtGjJYtl2r68=";
+    rev = "aaff1a13d702c35eba8df1cab3d7973ff828e139";
+    hash = "sha256-x1X8mjZDGR/RwIITo56BrQO1qmI67t0aR1WTEJ0W3io=";
   };
 
-  vendorHash = "sha256-LS99/DKKh+KHtbI5n8/Dw47Le5qowRQYLuCA+Apwi8I=";
+  vendorHash = "sha256-MN9npxcsvHOC1HokR9JxTZl5cxF2hyzxSiNoB5/jaJo=";
 
   passthru.updateScript = ./update.sh;
 
