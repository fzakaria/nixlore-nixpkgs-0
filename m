From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nest-cli: 12.0.11 -> 12.0.12
Date: Thu, 12 Nov 2026 23:35:51 +0000
Message-ID: <587423.patch.86577fb47630@nixpkgs.nixlore.dev>
In-Reply-To: <587423@nixpkgs.nixlore.dev>
References: <587423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587423/commits/86577fb47630aa4c454a08cf35b33498bf9e2bac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nest-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/nest-cli/package.nix b/pkgs/by-name/ne/nest-cli/package.nix
index 3414474f59eb..c8bfd0272a2f 100644
--- a/pkgs/by-name/ne/nest-cli/package.nix
+++ b/pkgs/by-name/ne/nest-cli/package.nix
@@ -9,16 +9,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "nest-cli";
-  version = "12.0.11";
+  version = "12.0.12";
 
   src = fetchFromGitHub {
     owner = "nestjs";
     repo = "nest-cli";
     tag = finalAttrs.version;
-    hash = "sha256-uasvd5yDT543xbtqmaKAYhDMosOjT8NX/+2Wj4z9lgY=";
+    hash = "sha256-JiIeB9QhY1R5b9pntX8snITMcy0WVHB0Z+Qkw8vbE+8=";
   };
 
-  npmDepsHash = "sha256-oa73vB0ADQXZZzXpV0FxqyNFaBlyXcTSb4eonmkCnk8=";
+  npmDepsHash = "sha256-TDMN/MI3obYOGw0lF/qftSUnEP1c8MFPI/PHm4tofzA=";
   npmFlags = [ "--legacy-peer-deps" ];
 
   env = {
