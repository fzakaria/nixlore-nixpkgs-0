From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] civicrm: 6.19.4 -> 6.20.0
Date: Thu, 12 Nov 2026 19:34:15 +0000
Message-ID: <587330.patch.a602ee96b2f8@nixpkgs.nixlore.dev>
In-Reply-To: <587330@nixpkgs.nixlore.dev>
References: <587330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587330/commits/a602ee96b2f8a3e6ff1df0c68a9e6599076f269d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/civicrm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ci/civicrm/package.nix b/pkgs/by-name/ci/civicrm/package.nix
index 600775f83f15..2707c3b1c665 100644
--- a/pkgs/by-name/ci/civicrm/package.nix
+++ b/pkgs/by-name/ci/civicrm/package.nix
@@ -6,7 +6,7 @@
 }:
 php.buildComposerProject2 (finalAttrs: {
   pname = "civicrm-core";
-  version = "6.19.4";
+  version = "6.20.0";
   __structuredAttrs = true;
   strictDeps = true;
   dontUnpack = false;
@@ -15,10 +15,10 @@ php.buildComposerProject2 (finalAttrs: {
     owner = "civicrm";
     repo = "civicrm-core";
     tag = finalAttrs.version;
-    hash = "sha256-uLVW2b+J0unvY1GcORMmwGl/77V8JwlJbmJRIaq4lbM=";
+    hash = "sha256-fSDIW1a5nnWPgOyIDmz3Erw1Kbpn1J/oHMQOu5s8zgs=";
   };
 
-  vendorHash = "sha256-oDk/iLjBJA8dj+65zMU6KkoWQwCa20X2v2cY4veN+Ag=";
+  vendorHash = "sha256-dttDu0IwtswtRvPugPPK5hCz/B59W0tuv8M4bYWTa8E=";
 
   installPhase = ''
     runHook preInstall
