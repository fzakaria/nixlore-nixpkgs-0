From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simdutf: 8.1.0 -> 8.2.0
Date: Tue, 14 Apr 2026 05:32:34 +0000
Message-ID: <509824.patch.2c4f063788b1@nixpkgs.nixlore.dev>
In-Reply-To: <509824@nixpkgs.nixlore.dev>
References: <509824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509824/commits/2c4f063788b1724b8f6c7edb0bcbabccfd56a072
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/simdutf/simdutf/compare/v8.1.0...v8.2.0
---
 pkgs/by-name/si/simdutf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/simdutf/package.nix b/pkgs/by-name/si/simdutf/package.nix
index 32af118891ac..f7bc7022f1d7 100644
--- a/pkgs/by-name/si/simdutf/package.nix
+++ b/pkgs/by-name/si/simdutf/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "simdutf";
-  version = "8.1.0";
+  version = "8.2.0";
 
   src = fetchFromGitHub {
     owner = "simdutf";
     repo = "simdutf";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-8a1J30guKz3ztZf5DGOaL7ZGVB0GpT5gtR1ZaAC4ucE=";
+    hash = "sha256-0eERD9/ZgaEStbeCiM3gi6IDPRU7ZwrSnGl+SL0Zcfc=";
   };
 
   # Fix build on darwin
