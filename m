From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtranslator: 50.0 -> 51.0
Date: Thu, 17 Sep 2026 05:09:38 +0000
Message-ID: <564110.patch.83d3150cf424@nixpkgs.nixlore.dev>
In-Reply-To: <564110@nixpkgs.nixlore.dev>
References: <564110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564110/commits/83d3150cf424ebf2ea575e1ef1fb9cf6c503d09d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtranslator/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gt/gtranslator/package.nix b/pkgs/by-name/gt/gtranslator/package.nix
index e27439a8d875..0b65d62a0f54 100644
--- a/pkgs/by-name/gt/gtranslator/package.nix
+++ b/pkgs/by-name/gt/gtranslator/package.nix
@@ -24,11 +24,11 @@
 
 stdenv.mkDerivation rec {
   pname = "gtranslator";
-  version = "50.0";
+  version = "51.0";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gtranslator/${lib.versions.major version}/gtranslator-${version}.tar.xz";
-    hash = "sha256-hXtRx49U30JBj/b6nmK4VU338CHLEjOMH8DYW5nJGO8=";
+    hash = "sha256-LcKDtONmJAZL3IXmV+tN4esB/rpiobDrOyIh/GwCx1o=";
   };
 
   nativeBuildInputs = [
