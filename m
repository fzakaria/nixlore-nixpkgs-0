From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdschema: 0.15.7 -> 0.16.0
Date: Fri, 20 Nov 2026 21:47:24 +0000
Message-ID: <591019.patch.060ea5dcc3a1@nixpkgs.nixlore.dev>
In-Reply-To: <591019@nixpkgs.nixlore.dev>
References: <591019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591019/commits/060ea5dcc3a1b1b9f8e575f25f1d6542c788a0d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdschema/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/md/mdschema/package.nix b/pkgs/by-name/md/mdschema/package.nix
index 26fa0e8bf292..f85ae0f76970 100644
--- a/pkgs/by-name/md/mdschema/package.nix
+++ b/pkgs/by-name/md/mdschema/package.nix
@@ -8,14 +8,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "mdschema";
-  version = "0.15.7";
+  version = "0.16.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jackchuka";
     repo = "mdschema";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-am2+7P4M0vL7Hk0CMRNdeTHJ3fW9bVc+EgSgftqlwGM=";
+    hash = "sha256-T/Ca1eEB8qjBOh4wcLC7BpbUd7f/36BKTRB9jhzOvWc=";
   };
 
   vendorHash = "sha256-oi56+F7ElNxwd1l95KA8Awpk6e+bv83E64pqZJ1Qr2g=";
