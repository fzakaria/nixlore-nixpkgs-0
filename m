From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iceshelf: 0-unstable-2025-06-29 -> 0-unstable-2026-09-17
Date: Thu, 20 Aug 2026 01:18:35 +0000
Message-ID: <554554.patch.27d0086cd06a@nixpkgs.nixlore.dev>
In-Reply-To: <554554@nixpkgs.nixlore.dev>
References: <554554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554554/commits/27d0086cd06a490099726fc177db601bee4c9abc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/iceshelf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ic/iceshelf/package.nix b/pkgs/by-name/ic/iceshelf/package.nix
index 67de9f0768ae..6ebc577adae8 100644
--- a/pkgs/by-name/ic/iceshelf/package.nix
+++ b/pkgs/by-name/ic/iceshelf/package.nix
@@ -9,14 +9,14 @@
 
 python3Packages.buildPythonApplication {
   pname = "iceshelf";
-  version = "0-unstable-2025-06-29";
+  version = "0-unstable-2026-09-17";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "mrworf";
     repo = "iceshelf";
-    rev = "5380c49e3f7f3df04b61a494b2d94db2f2c65e25";
-    sha256 = "hiJZX6HG6a9kUr8R7DdkPBcuH3tmVJthWXrPtCaVayU=";
+    rev = "a99b802ea1998da2d1b667004314eef787ff419c";
+    sha256 = "GsJyFzM4k+S3jSR8/ncYto4mhRtatCU9jtRDNYesBUE=";
   };
 
   propagatedBuildInputs = [
