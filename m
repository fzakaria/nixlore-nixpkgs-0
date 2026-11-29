From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apache-jena: 6.2.0 -> 6.3.0
Date: Sun, 29 Nov 2026 22:28:36 +0000
Message-ID: <595258.patch.56aca1f02e6c@nixpkgs.nixlore.dev>
In-Reply-To: <595258@nixpkgs.nixlore.dev>
References: <595258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595258/commits/56aca1f02e6c04a84e13eba87ba3f90d969412ca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apache-jena/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/apache-jena/package.nix b/pkgs/by-name/ap/apache-jena/package.nix
index f736047f7ec5..bafc3b209cfa 100644
--- a/pkgs/by-name/ap/apache-jena/package.nix
+++ b/pkgs/by-name/ap/apache-jena/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "apache-jena";
-  version = "6.2.0";
+  version = "6.3.0";
 
   src = fetchurl {
     url = "mirror://apache/jena/binaries/apache-jena-${finalAttrs.version}.tar.gz";
-    hash = "sha256-FMEu9KovAHikc75LELAV4OC4XnZ9aGfoWBZ53o/sP24=";
+    hash = "sha256-QwOe1EtV7O6AEHIsuRApe0LV/TIcgGQu1Hcy/nFsrg8=";
   };
 
   nativeBuildInputs = [
