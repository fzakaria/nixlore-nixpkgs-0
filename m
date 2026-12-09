From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glow: 3.0.0 -> 3.1.0
Date: Wed, 09 Dec 2026 19:51:34 +0000
Message-ID: <600001.patch.d2241df8ac71@nixpkgs.nixlore.dev>
In-Reply-To: <600001@nixpkgs.nixlore.dev>
References: <600001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600001/commits/d2241df8ac7195deb59053c252fac9f11c3ed566
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glow/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/glow/package.nix b/pkgs/by-name/gl/glow/package.nix
index 1b56ab454d39..ad9da46ffebe 100644
--- a/pkgs/by-name/gl/glow/package.nix
+++ b/pkgs/by-name/gl/glow/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "glow";
-  version = "3.0.0";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "charmbracelet";
     repo = "glow";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-JgFJwfLzw1DS5I2x75B0IFsotJF3W9ZDHVgl+VJXFps=";
+    hash = "sha256-zLD6bUWxGmKmgOSKKlxReKomWt/avLRVeSR/b9pTLsc=";
   };
 
-  vendorHash = "sha256-hxPwlWbmIFcKTtvmryFcYZbagLNFMGbkPMkXKRf95q8=";
+  vendorHash = "sha256-YgfNleFT9/i18CCdKxg+bUX9pYlAsr6hCa1CJuurT4w=";
 
   nativeBuildInputs = [ installShellFiles ];
 
