From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sub-store: 2.44.7 -> 2.44.25
Date: Sun, 22 Nov 2026 14:48:13 +0000
Message-ID: <591753.patch.0cf4709916c3@nixpkgs.nixlore.dev>
In-Reply-To: <591753@nixpkgs.nixlore.dev>
References: <591753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591753/commits/0cf4709916c30b18b5512ef5ab4b126af37700fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sub-store/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/sub-store/package.nix b/pkgs/by-name/su/sub-store/package.nix
index b2e306c8c491..860b1362927c 100644
--- a/pkgs/by-name/su/sub-store/package.nix
+++ b/pkgs/by-name/su/sub-store/package.nix
@@ -16,13 +16,13 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "sub-store";
-  version = "2.44.7";
+  version = "2.44.25";
 
   src = fetchFromGitHub {
     owner = "sub-store-org";
     repo = "Sub-Store";
     tag = finalAttrs.version;
-    hash = "sha256-uzA9ENkfMoz8egMx683+jiS7QBXJWN+qq1sDebvgVKg=";
+    hash = "sha256-PUzmTIVIbxtJUWuVR3Xc6XgT1fRQuH3qo7xsMVwjHpQ=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/backend";
