From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] models-dev: 0-unstable-2025-07-30 -> 0-unstable-2025-07-31
Date: Thu, 31 Jul 2025 08:57:11 +0000
Message-ID: <429782.patch.5b54c60b8703@nixpkgs.nixlore.dev>
In-Reply-To: <429782@nixpkgs.nixlore.dev>
References: <429782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429782/commits/5b54c60b87031b927e224a0be5014fe93b4fab55
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/models-dev/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index 2ee9122868f2..0c0ffbf851ba 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -17,12 +17,12 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "models-dev";
-  version = "0-unstable-2025-07-30";
+  version = "0-unstable-2025-07-31";
   src = fetchFromGitHub {
     owner = "sst";
     repo = "models.dev";
-    rev = "2bc25f1c57a61c0bcb29e4a7ed331be332991c15";
-    hash = "sha256-xCYu8AsTtH9ZVhFZ/sxukj92RSwZGmeQRE3COmiRqI4=";
+    rev = "60f2d80bc087ded768a8c6c36981f43822871c78";
+    hash = "sha256-mE+ptgTETbF/QIhMwOOVkbT9Jeus8ceGbninagPqgeU=";
   };
 
   node_modules = stdenvNoCC.mkDerivation {
