From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.msmart-ng: 2026.11.0 -> 2026.11.1
Date: Thu, 03 Dec 2026 12:20:15 +0000
Message-ID: <597045.patch.4e0234af8293@nixpkgs.nixlore.dev>
In-Reply-To: <597045@nixpkgs.nixlore.dev>
References: <597045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597045/commits/4e0234af8293e61b34e172e14cc7bc78ccf1195f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/msmart-ng/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/msmart-ng/default.nix b/pkgs/development/python-modules/msmart-ng/default.nix
index 523358a766d8..5e7137e57ad8 100644
--- a/pkgs/development/python-modules/msmart-ng/default.nix
+++ b/pkgs/development/python-modules/msmart-ng/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "msmart-ng";
-  version = "2026.11.0";
+  version = "2026.11.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mill1000";
     repo = "midea-msmart";
     tag = version;
-    hash = "sha256-aeY+jUnFikJkDttlVUaHCaNSSD7WqQgO//42sO12OdU=";
+    hash = "sha256-uw6PZszZSm6kK5MuT/lkJmXsqOLfZVG7zUIAI9bdnok=";
   };
 
   build-system = [
