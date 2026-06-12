From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plocate: Fix the package license
Date: Fri, 12 Jun 2026 17:06:52 +0000
Message-ID: <531087.patch.77c559f039da@nixpkgs.nixlore.dev>
In-Reply-To: <531087@nixpkgs.nixlore.dev>
References: <531087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531087/commits/77c559f039da586bade3f90dbff2ecc84811e6dc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c228984ad626cd35d118e329e967555190443814)
---
 pkgs/by-name/pl/plocate/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pl/plocate/package.nix b/pkgs/by-name/pl/plocate/package.nix
index c4dcb8bff05e..22fec9f70740 100644
--- a/pkgs/by-name/pl/plocate/package.nix
+++ b/pkgs/by-name/pl/plocate/package.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Much faster locate";
     homepage = "https://plocate.sesse.net/";
-    license = lib.licenses.mit;
+    license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
       peterhoeg
       SuperSandro2000
