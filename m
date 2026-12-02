From: "Joachim Ernst" <joachim.ernst@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exim: 4.100.2 -> 4.100.3
Date: Wed, 02 Dec 2026 18:26:32 +0000
Message-ID: <596743.patch.2c1128a93bab@nixpkgs.nixlore.dev>
In-Reply-To: <596743@nixpkgs.nixlore.dev>
References: <596743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596743/commits/2c1128a93bab5700090112ee3eab8838ade4a281
X-GitHub-Login: helsinki-Jo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exim/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exim/package.nix b/pkgs/by-name/ex/exim/package.nix
index dc3f1f2c940b..810695804aa0 100644
--- a/pkgs/by-name/ex/exim/package.nix
+++ b/pkgs/by-name/ex/exim/package.nix
@@ -39,11 +39,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "exim";
-  version = "4.100.2";
+  version = "4.100.3";
 
   src = fetchurl {
     url = "https://ftp.exim.org/pub/exim/exim4/exim-${finalAttrs.version}.tar.xz";
-    hash = "sha256-BMmVi/Fefj1Rj7VfizQ8ukeJRHISvGmam+Kx0RwQFvY=";
+    hash = "sha256-frZutrZrv1IeS8PjDfbk2Nd3NEeFORbA4LTykK0qgIY=";
   };
 
   enableParallelBuilding = true;
