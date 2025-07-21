From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pygtfs: 0.1.9 -> 0.1.10
Date: Mon, 21 Jul 2025 07:41:36 +0000
Message-ID: <427086.patch.4d477cbf047a@nixpkgs.nixlore.dev>
In-Reply-To: <427086@nixpkgs.nixlore.dev>
References: <427086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427086/commits/4d477cbf047a47815e164adc8cf6c919774a7490
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygtfs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pygtfs/default.nix b/pkgs/development/python-modules/pygtfs/default.nix
index fc022bcfcedd..af9474ac35a6 100644
--- a/pkgs/development/python-modules/pygtfs/default.nix
+++ b/pkgs/development/python-modules/pygtfs/default.nix
@@ -13,12 +13,12 @@
 
 buildPythonPackage rec {
   pname = "pygtfs";
-  version = "0.1.9";
+  version = "0.1.10";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-J5vu51OOMabWd8h60PpvvBiCnwQlhEnBywNXxy9hOuA=";
+    hash = "sha256-bOG/bXz97eWM77AprQvEgtl9g2fQbbKcwniF1fAC0d0=";
   };
 
   build-system = [
