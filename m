From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sprite: 2026-10-20-hotfix.1 -> 2026-11-03
Date: Thu, 12 Nov 2026 18:32:52 +0000
Message-ID: <587303.patch.7c0a057746c7@nixpkgs.nixlore.dev>
In-Reply-To: <587303@nixpkgs.nixlore.dev>
References: <587303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587303/commits/7c0a057746c7c943ea4a151fb3a6801b5468c867
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/sprite/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sp/sprite/package.nix b/pkgs/by-name/sp/sprite/package.nix
index 7c44942b9198..f389680df2cf 100644
--- a/pkgs/by-name/sp/sprite/package.nix
+++ b/pkgs/by-name/sp/sprite/package.nix
@@ -9,7 +9,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "sprite";
-  version = "2026-10-20-hotfix.1";
+  version = "2026-11-03";
 
   src = fetchurl {
     url = "https://sprites.dev/dl/client/${finalAttrs.version}/sprite-${
@@ -17,9 +17,9 @@ stdenv.mkDerivation (finalAttrs: {
     }-${if stdenv.hostPlatform.isx86_64 then "x86_64" else "aarch64"}";
     hash =
       {
-        aarch64-darwin = "sha256-PwqCYRBuq9BHaHsqELdeTrFIsMF3ONgqHRur2G7d9mg=";
-        aarch64-linux = "sha256-QPaJYk09BLcWC+6fSjVjgYvvqShmyfRmytr/vRxdDyI=";
-        x86_64-linux = "sha256-c0j1RlL7zK6nnX60tXJC5h89ZXOSfeqqFCfbRGHQorI=";
+        aarch64-darwin = "sha256-cR1q85SAd6HD5HZYp0wdjn59MfvGKDRekMoyq06auWA=";
+        aarch64-linux = "sha256-yCyDv+0o5LZ8LGv2Owrsua3cTFaOzLau85nyG/zG1IY=";
+        x86_64-linux = "sha256-cxr0d+z3Mo/RiMZ7NkmHTJEHtvAJfCWIjQ3Req2CNSc=";
       }
       .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
   };
