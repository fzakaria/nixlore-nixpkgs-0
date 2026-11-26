From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exim: 4.100.1 -> 4.100.2
Date: Thu, 26 Nov 2026 01:20:43 +0000
Message-ID: <593378.patch.e0acd517e49e@nixpkgs.nixlore.dev>
In-Reply-To: <593378@nixpkgs.nixlore.dev>
References: <593378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593378/commits/e0acd517e49e657d27df8724257de113a8b4df5a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exim/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exim/package.nix b/pkgs/by-name/ex/exim/package.nix
index e71750190b0c..dc3f1f2c940b 100644
--- a/pkgs/by-name/ex/exim/package.nix
+++ b/pkgs/by-name/ex/exim/package.nix
@@ -39,11 +39,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "exim";
-  version = "4.100.1";
+  version = "4.100.2";
 
   src = fetchurl {
     url = "https://ftp.exim.org/pub/exim/exim4/exim-${finalAttrs.version}.tar.xz";
-    hash = "sha256-6ftB9nJKWxNtZMnRnbxfJklK+Hmj5+MZD5Fjnqp5+g0=";
+    hash = "sha256-BMmVi/Fefj1Rj7VfizQ8ukeJRHISvGmam+Kx0RwQFvY=";
   };
 
   enableParallelBuilding = true;
