From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sabctools: 9.7.2 -> 10.4.0
Date: Thu, 12 Nov 2026 09:46:08 +0000
Message-ID: <587095.patch.7095340779c5@nixpkgs.nixlore.dev>
In-Reply-To: <587095@nixpkgs.nixlore.dev>
References: <587095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587095/commits/7095340779c50a03be64be2ca6e670f4785e5e57
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sabctools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sabctools/default.nix b/pkgs/development/python-modules/sabctools/default.nix
index 067ff98b6e67..7f1551958026 100644
--- a/pkgs/development/python-modules/sabctools/default.nix
+++ b/pkgs/development/python-modules/sabctools/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage rec {
   pname = "sabctools";
-  version = "9.7.2";
+  version = "10.4.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-vAxV9WipR6n8oQp4XPwIZ+2vUlZbGzZTKal3aZYpz0s=";
+    hash = "sha256-zzpdwb9tC1Xv8rXlnyNLswhUIDrzul+H2XVjOViuxqw=";
   };
 
   build-system = [
