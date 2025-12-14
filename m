From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.optype: 0.14.0 -> 0.15.0
Date: Sun, 14 Dec 2025 08:44:46 +0000
Message-ID: <470657.patch.82ce8e547d8b@nixpkgs.nixlore.dev>
In-Reply-To: <470657@nixpkgs.nixlore.dev>
References: <470657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470657/commits/82ce8e547d8b1f3052a3a95598ca7d3c1a0c625a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/optype/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/optype/default.nix b/pkgs/development/python-modules/optype/default.nix
index 1477f354290b..c7f3d8225d29 100644
--- a/pkgs/development/python-modules/optype/default.nix
+++ b/pkgs/development/python-modules/optype/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage {
   pname = "optype";
-  version = "0.14.0";
+  version = "0.15.0";
   pyproject = true;
 
   src = fetchFromGitHub {
