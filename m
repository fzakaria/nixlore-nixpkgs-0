From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cloudcheck: 11.1.0 -> 11.2.0
Date: Wed, 21 Oct 2026 13:24:32 +0000
Message-ID: <576832.patch.3254b4361377@nixpkgs.nixlore.dev>
In-Reply-To: <576832@nixpkgs.nixlore.dev>
References: <576832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576832/commits/3254b436137796a8ccaaeada8e415c3f703def37
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cloudcheck/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cloudcheck/default.nix b/pkgs/development/python-modules/cloudcheck/default.nix
index bbeb2eb5de8b..02897a8394e8 100644
--- a/pkgs/development/python-modules/cloudcheck/default.nix
+++ b/pkgs/development/python-modules/cloudcheck/default.nix
@@ -15,19 +15,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cloudcheck";
-  version = "11.1.0";
+  version = "11.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "blacklanternsecurity";
     repo = "cloudcheck";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rOMr7J6XZGjWq11Mlr3gkE7IpBlBeQ30gJ5uGXfbxTI=";
+    hash = "sha256-85hjW1hcv8neMEj6BM6AumkUcFiko2jd1diR4qdUMfo=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-OmWW3+nCx8a0X25kKQ97+MJlCb7mOh9WN4zI+3oOTd4=";
+    hash = "sha256-tP46N1qoNiMFQYY2wJ1YeiNecOiJqW3ZeqFog5VBaVw=";
   };
 
   nativeBuildInputs = with rustPlatform; [
