From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gildas: 20260801_a -> 20260901_a
Date: Sun, 06 Sep 2026 00:00:52 +0000
Message-ID: <560361.patch.e149ea571781@nixpkgs.nixlore.dev>
In-Reply-To: <560361@nixpkgs.nixlore.dev>
References: <560361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560361/commits/e149ea571781a4efe67598b9a29e179a5e2f4c8d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gildas/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gildas/package.nix b/pkgs/by-name/gi/gildas/package.nix
index a587e8558601..d68c59122fd0 100644
--- a/pkgs/by-name/gi/gildas/package.nix
+++ b/pkgs/by-name/gi/gildas/package.nix
@@ -26,8 +26,8 @@ let
 in
 
 stdenv.mkDerivation rec {
-  srcVersion = "aug26a";
-  version = "20260801_a";
+  srcVersion = "sep26a";
+  version = "20260901_a";
   pname = "gildas";
 
   src = fetchurl {
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
       "http://www.iram.fr/~gildas/dist/gildas-src-${srcVersion}.tar.xz"
       "http://www.iram.fr/~gildas/dist/archive/gildas/gildas-src-${srcVersion}.tar.xz"
     ];
-    hash = "sha256-NqIgUyjzYoq2fsalaPEHCyxE4cbwXj+azmVxEBOPi6s=";
+    hash = "sha256-QdpUq3zZFJiuthYapgCHZ9HH4Qx/PAy5kLpRSWl6MMA=";
   };
 
   nativeBuildInputs = [
