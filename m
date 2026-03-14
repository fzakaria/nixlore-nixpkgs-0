From: "Luna Schwalbe" <dev@luna.gl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _7zz: add 7-zip to description for discoverability
Date: Sat, 14 Mar 2026 12:15:15 +0000
Message-ID: <499812.patch.351ed4e8b782@nixpkgs.nixlore.dev>
In-Reply-To: <499812@nixpkgs.nixlore.dev>
References: <499812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499812/commits/351ed4e8b782c05851151e5e4c0cd0d017894e30
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the moment, https://search.nixos.org does not include this package
in its results when searching for either "7zip" or "7-zip".
Since most users are more familiar with the name 7-Zip than the executable
7zz, we want to increase discoverability of this package.

(cherry picked from commit 333ba9f7dca149e22d7d494517537247afb2df6a)
---
 pkgs/by-name/_7/_7zz/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/_7/_7zz/package.nix b/pkgs/by-name/_7/_7zz/package.nix
index cc084c3e199b..7851f97461a3 100644
--- a/pkgs/by-name/_7/_7zz/package.nix
+++ b/pkgs/by-name/_7/_7zz/package.nix
@@ -123,7 +123,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
-    description = "Command line archiver utility";
+    description = "Command line version of the 7-Zip archiver utility";
     homepage = "https://7-zip.org";
     license =
       with lib.licenses;
