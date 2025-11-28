From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] y-cruncher: 0.8.6.9545 -> 0.8.7.9547
Date: Fri, 28 Nov 2025 16:50:22 +0000
Message-ID: <465988.patch.49549fe7c9d9@nixpkgs.nixlore.dev>
In-Reply-To: <465988@nixpkgs.nixlore.dev>
References: <465988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465988/commits/49549fe7c9d99edb1708e8ea76d1725736d2debd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b8f255ae1cbf46334bdd3f8ba7416dbbdad5ff96)
---
 pkgs/by-name/y-/y-cruncher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/y-/y-cruncher/package.nix b/pkgs/by-name/y-/y-cruncher/package.nix
index d5b90c162be0..ae5f35446e26 100644
--- a/pkgs/by-name/y-/y-cruncher/package.nix
+++ b/pkgs/by-name/y-/y-cruncher/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "y-cruncher";
-  version = "0.8.6.9545";
+  version = "0.8.7.9547";
 
   src = fetchurl {
     url = "https://github.com/Mysticial/y-cruncher/releases/download/v${finalAttrs.version}/y-cruncher.v${finalAttrs.version}-static.tar.xz";
-    hash = "sha256-R57uTP45CXGi3+dcH0eyxR2ewjZKNxIyGHyh6mh7FUk=";
+    hash = "sha256-4i/zRPQnY1INIzHxntYXfzp8eKxb1GLpwGDDgmcYFJA=";
   };
 
   nativeBuildInputs = [
