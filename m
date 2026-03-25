From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.intake: 2.0.8 -> 2.0.9
Date: Wed, 25 Mar 2026 19:15:21 +0000
Message-ID: <503474.patch.d265ec4e708c@nixpkgs.nixlore.dev>
In-Reply-To: <503474@nixpkgs.nixlore.dev>
References: <503474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503474/commits/d265ec4e708c14490424d1df5880dba40d3378b1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/intake/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/intake/default.nix b/pkgs/development/python-modules/intake/default.nix
index 6fcd03afa37b..59e9d6699785 100644
--- a/pkgs/development/python-modules/intake/default.nix
+++ b/pkgs/development/python-modules/intake/default.nix
@@ -29,14 +29,14 @@
 
 buildPythonPackage rec {
   pname = "intake";
-  version = "2.0.8";
+  version = "2.0.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "intake";
     repo = "intake";
     tag = version;
-    hash = "sha256-Mjf4CKLFrIti9pFP6HTt1D/iYw0WMowLIfMdfM7Db+E=";
+    hash = "sha256-DiALGrJP4vLWygzZprjYCFM+TYtMS7NVM3+MTyjzcs0=";
   };
 
   nativeBuildInputs = [
