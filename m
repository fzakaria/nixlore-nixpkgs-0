From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lagrange: 2.0.4 -> 2.0.5
Date: Sat, 05 Dec 2026 08:18:10 +0000
Message-ID: <597842.patch.ff4ab7025522@nixpkgs.nixlore.dev>
In-Reply-To: <597842@nixpkgs.nixlore.dev>
References: <597842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597842/commits/ff4ab70255223b347cf3c4054f4cea5893ecfb42
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lagrange/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/lagrange/package.nix b/pkgs/by-name/la/lagrange/package.nix
index 5dab101eb35d..568525b57bfe 100644
--- a/pkgs/by-name/la/lagrange/package.nix
+++ b/pkgs/by-name/la/lagrange/package.nix
@@ -25,13 +25,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lagrange";
-  version = "2.0.4";
+  version = "2.0.5";
 
   src = fetchFromGitHub {
     owner = "skyjake";
     repo = "lagrange";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HKywr8GRGieIXNjmXj7t46lDoMjhAhsbX2eyFqjWGsY=";
+    hash = "sha256-Ar7vTWk5aIvWh9ZckRG2pTR2OWkX7r+4YsLSpFisLxc=";
   };
 
   nativeBuildInputs = [
