From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flyway: 13.2.0 -> 13.8.0
Date: Thu, 27 Aug 2026 02:08:23 +0000
Message-ID: <556891.patch.c52648550a32@nixpkgs.nixlore.dev>
In-Reply-To: <556891@nixpkgs.nixlore.dev>
References: <556891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556891/commits/c52648550a32b266104058aeb20b7321741407cd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flyway/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flyway/package.nix b/pkgs/by-name/fl/flyway/package.nix
index 457323807f22..90e22a867737 100644
--- a/pkgs/by-name/fl/flyway/package.nix
+++ b/pkgs/by-name/fl/flyway/package.nix
@@ -9,10 +9,10 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "flyway";
-  version = "13.2.0";
+  version = "13.8.0";
   src = fetchurl {
     url = "https://github.com/flyway/flyway/releases/download/flyway-${finalAttrs.version}/flyway-commandline-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-uEZCZtG4YzTBcEPvG9T9YbALbQnNfU4HFeS6MAaD2kM=";
+    sha256 = "sha256-93PlNpw+nAQOEXg1vG8MwxBzMZW1irYF8DrLOkFbv6g=";
   };
   nativeBuildInputs = [ makeWrapper ];
   dontBuild = true;
