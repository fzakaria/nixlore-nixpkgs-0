From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sub-store: 2.44.25 -> 2.44.37
Date: Wed, 02 Dec 2026 18:22:37 +0000
Message-ID: <596741.patch.009dfe4b411d@nixpkgs.nixlore.dev>
In-Reply-To: <596741@nixpkgs.nixlore.dev>
References: <596741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596741/commits/009dfe4b411d976d58df8d1171107f9cf064969f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ab00470d7624ffd4e9347a4361d8c41ecc9b3751)
---
 pkgs/by-name/su/sub-store/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/sub-store/package.nix b/pkgs/by-name/su/sub-store/package.nix
index 860b1362927c..1fc1a08b7f63 100644
--- a/pkgs/by-name/su/sub-store/package.nix
+++ b/pkgs/by-name/su/sub-store/package.nix
@@ -16,13 +16,13 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "sub-store";
-  version = "2.44.25";
+  version = "2.44.37";
 
   src = fetchFromGitHub {
     owner = "sub-store-org";
     repo = "Sub-Store";
     tag = finalAttrs.version;
-    hash = "sha256-PUzmTIVIbxtJUWuVR3Xc6XgT1fRQuH3qo7xsMVwjHpQ=";
+    hash = "sha256-A917WORSAETD3uHtwGJ8OV1r8jSdKqfJpge8jOJtTtQ=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/backend";
@@ -49,7 +49,7 @@ buildNpmPackage (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-KPH5h9ofuyu0PZlSSE0PjI/0yYFTKs72Q10h0y+KF74=";
+    hash = "sha256-CmAmZycO/ObCChi3vUOK+WofPrzgPOQfyuhsHmK9lNg=";
   };
 
   npmConfigHook = pnpmConfigHook;
