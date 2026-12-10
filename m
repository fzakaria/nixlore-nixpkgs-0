From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enlightenment.evisum: 2.0.19 -> 2.0.21
Date: Thu, 10 Dec 2026 15:53:36 +0000
Message-ID: <600387.patch.51f9f52d384e@nixpkgs.nixlore.dev>
In-Reply-To: <600387@nixpkgs.nixlore.dev>
References: <600387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600387/commits/51f9f52d384e00281710f30cea563d384074f336
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/enlightenment/evisum/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/enlightenment/evisum/default.nix b/pkgs/desktops/enlightenment/evisum/default.nix
index 462c91da767f..0452a4e56188 100644
--- a/pkgs/desktops/enlightenment/evisum/default.nix
+++ b/pkgs/desktops/enlightenment/evisum/default.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "evisum";
-  version = "2.0.19";
+  version = "2.0.21";
 
   src = fetchurl {
     url = "https://download.enlightenment.org/rel/apps/evisum/evisum-${finalAttrs.version}.tar.xz";
-    hash = "sha256-b8NIyOaXWYPfwjkPPrLRwGEZMDeisS38bfzdstwToLA=";
+    hash = "sha256-Z4N/Ui/P68LT5rO0bEHM2qWGx54nvZxEqjoc4cGGm8U=";
   };
 
   nativeBuildInputs = [
