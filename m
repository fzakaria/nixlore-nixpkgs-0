From: "Brandon Chinn" <brandonchinn178@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] hooky: 1.0.7 -> 1.0.8
Date: Sat, 21 Nov 2026 00:32:07 +0000
Message-ID: <591097.patch.e7aed32a787e@nixpkgs.nixlore.dev>
In-Reply-To: <591097@nixpkgs.nixlore.dev>
References: <591097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591097/commits/e7aed32a787ed8d510c5fb20baf5a60a0cc5209a
X-GitHub-Login: brandonchinn178
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/hooky/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ho/hooky/package.nix b/pkgs/by-name/ho/hooky/package.nix
index 295024e6b38f..0aeb118ab304 100644
--- a/pkgs/by-name/ho/hooky/package.nix
+++ b/pkgs/by-name/ho/hooky/package.nix
@@ -14,13 +14,13 @@ haskell.lib.compose.justStaticExecutables (
     { mkDerivation }:
     mkDerivation {
       pname = "hooky";
-      version = "1.0.7";
+      version = "1.0.8";
 
       src = fetchFromGitHub {
         owner = "brandonchinn178";
         repo = "hooky";
-        rev = "24359d44a05b9c0f3615f40b13456157112de33c";
-        hash = "sha256-zPS0z3tyxCm4vlXNrkScysfyMaj67RaKhoi7x00uGis=";
+        rev = "31a81c6a699912c5181ce3d38e7981d3e4f279ff";
+        hash = "sha256-je5yL8D6JXO7JvxnwyoWkSRqpcx3RynbT9BMx8sfYT8=";
       };
 
       isLibrary = true;
