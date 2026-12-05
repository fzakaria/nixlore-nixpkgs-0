From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sprite: 2026-11-03 -> 2026-12-02
Date: Sat, 05 Dec 2026 01:12:44 +0000
Message-ID: <597746.patch.62ccd4c0ae1c@nixpkgs.nixlore.dev>
In-Reply-To: <597746@nixpkgs.nixlore.dev>
References: <597746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597746/commits/62ccd4c0ae1ca22fbc44ef5969468e4091a85462
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/sprite/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sp/sprite/package.nix b/pkgs/by-name/sp/sprite/package.nix
index f389680df2cf..60c53c3afbf5 100644
--- a/pkgs/by-name/sp/sprite/package.nix
+++ b/pkgs/by-name/sp/sprite/package.nix
@@ -9,7 +9,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "sprite";
-  version = "2026-11-03";
+  version = "2026-12-02";
 
   src = fetchurl {
     url = "https://sprites.dev/dl/client/${finalAttrs.version}/sprite-${
@@ -17,9 +17,9 @@ stdenv.mkDerivation (finalAttrs: {
     }-${if stdenv.hostPlatform.isx86_64 then "x86_64" else "aarch64"}";
     hash =
       {
-        aarch64-darwin = "sha256-cR1q85SAd6HD5HZYp0wdjn59MfvGKDRekMoyq06auWA=";
-        aarch64-linux = "sha256-yCyDv+0o5LZ8LGv2Owrsua3cTFaOzLau85nyG/zG1IY=";
-        x86_64-linux = "sha256-cxr0d+z3Mo/RiMZ7NkmHTJEHtvAJfCWIjQ3Req2CNSc=";
+        aarch64-darwin = "sha256-mwljCrOOUPLKoqRiFOEOrNsqiBCvsa+OcY12g42bMus=";
+        aarch64-linux = "sha256-aQR5GOhjRsPqfl3XjH/WKqidj1R6ifV1+QcAf9JZMeI=";
+        x86_64-linux = "sha256-gWaf05uS/MrOtNTuq8iBKkVY9nCQlNqJqRJkglxHDxA=";
       }
       .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
   };
