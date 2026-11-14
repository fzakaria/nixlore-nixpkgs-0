From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kaledis: 4.1.0 -> 4.1.1
Date: Sat, 14 Nov 2026 02:14:57 +0000
Message-ID: <587934.patch.5c048a1508df@nixpkgs.nixlore.dev>
In-Reply-To: <587934@nixpkgs.nixlore.dev>
References: <587934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587934/commits/5c048a1508dfa7c2429040413380f056566bbf0e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kaledis/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/kaledis/package.nix b/pkgs/by-name/ka/kaledis/package.nix
index 8569323bd88b..d71d015a52bc 100644
--- a/pkgs/by-name/ka/kaledis/package.nix
+++ b/pkgs/by-name/ka/kaledis/package.nix
@@ -14,17 +14,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kaledis";
-  version = "4.1.0";
+  version = "4.1.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "orpos";
     repo = "kaledis";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SHjjhPnmovFWem3UEvnldbP/4vhlJqruo9EwDFDiDvM=";
+    hash = "sha256-GekS+p+3j3VY+ftuUcCfHUX18LczpWvSE0B7YTAWCFc=";
   };
 
-  cargoHash = "sha256-UHUqSuI/r3Fv5Fh1l8u+9QGi73oTut9Ij/G6NGc89FA=";
+  cargoHash = "sha256-I9Xw0HILgGINx2Obc8MN/7m7VL7wXbh8fpsQHN9qJXs=";
 
   # We exclude doctests as they're broken in the upstream release
   cargoTestFlags = [
