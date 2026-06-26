From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.uuid-utils: 0.16.1 -> 1.0.0a2
Date: Fri, 26 Jun 2026 14:10:18 +0000
Message-ID: <535690.patch.f7958e79242b@nixpkgs.nixlore.dev>
In-Reply-To: <535690@nixpkgs.nixlore.dev>
References: <535690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535690/commits/f7958e79242b7b3c51e467e6dcdb090f846a34ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uuid-utils/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/uuid-utils/default.nix b/pkgs/development/python-modules/uuid-utils/default.nix
index 0e76ff406aa3..8f8dd7c14751 100644
--- a/pkgs/development/python-modules/uuid-utils/default.nix
+++ b/pkgs/development/python-modules/uuid-utils/default.nix
@@ -9,19 +9,19 @@
 
 buildPythonPackage rec {
   pname = "uuid-utils";
-  version = "0.16.1";
+  version = "1.0.0a2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aminalaee";
     repo = "uuid-utils";
     tag = version;
-    hash = "sha256-5pGBc1+2Vx0nIwhLFBy/Mx5GLLzA7Oj4eWPPCfBV1v4=";
+    hash = "sha256-NoN1JzarU/s4jR3lx2YiImNv3zGgxm/2Nce4s9mVX/Q=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname src version;
-    hash = "sha256-o9fmecoYGu+UR0/Km6sGq5buVo8qHKnBSuvvfogmkx0=";
+    hash = "sha256-iYYYfPL4afHDAAEFmzwe7oFnnJH/cdf9NLWUB07YdhU=";
   };
 
   nativeBuildInputs = with rustPlatform; [
