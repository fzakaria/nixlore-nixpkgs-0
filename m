From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pywfa: 0.5.1 -> 0.6.0
Date: Fri, 23 Oct 2026 02:22:25 +0000
Message-ID: <577630.patch.7a3153f22261@nixpkgs.nixlore.dev>
In-Reply-To: <577630@nixpkgs.nixlore.dev>
References: <577630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577630/commits/7a3153f222611daf68a8335033b471190c928359
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pywfa/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pywfa/default.nix b/pkgs/development/python-modules/pywfa/default.nix
index 8b929bda9070..17de720af281 100644
--- a/pkgs/development/python-modules/pywfa/default.nix
+++ b/pkgs/development/python-modules/pywfa/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "pywfa";
-  version = "0.5.1";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kcleal";
     repo = "pywfa";
     tag = "v${version}";
-    hash = "sha256-TeJ7Jq4LR+I1+zeMeBtHZa9dR+CRJJG5sT99tB227P8=";
+    hash = "sha256-VMKQFlVvTDGBhV+NuwQAVDQLtxlYqYh/GwerPq7IweU=";
   };
 
   nativeBuildInputs = [
