From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cloudcheck: 11.2.0 -> 11.2.1
Date: Thu, 19 Nov 2026 01:31:01 +0000
Message-ID: <590191.patch.ba3c217910a7@nixpkgs.nixlore.dev>
In-Reply-To: <590191@nixpkgs.nixlore.dev>
References: <590191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590191/commits/ba3c217910a7d36faa592d46a28e1051c4b48665
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cloudcheck/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cloudcheck/default.nix b/pkgs/development/python-modules/cloudcheck/default.nix
index 02897a8394e8..915751b3917d 100644
--- a/pkgs/development/python-modules/cloudcheck/default.nix
+++ b/pkgs/development/python-modules/cloudcheck/default.nix
@@ -15,19 +15,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cloudcheck";
-  version = "11.2.0";
+  version = "11.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "blacklanternsecurity";
     repo = "cloudcheck";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-85hjW1hcv8neMEj6BM6AumkUcFiko2jd1diR4qdUMfo=";
+    hash = "sha256-HBSu2Vzh2is8qPJTozlHzK2H3r3aU20pi+Ze3obdxbs=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-tP46N1qoNiMFQYY2wJ1YeiNecOiJqW3ZeqFog5VBaVw=";
+    hash = "sha256-RY7PnqUFjT9EO+9ogpjiXGz2/oe9WZgY/Mjj7tzjfNA=";
   };
 
   nativeBuildInputs = with rustPlatform; [
