From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gpsoauth: 2.0.0 -> 3.0.1
Date: Fri, 06 Nov 2026 05:58:40 +0000
Message-ID: <583881.patch.f54421062e7d@nixpkgs.nixlore.dev>
In-Reply-To: <583881@nixpkgs.nixlore.dev>
References: <583881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583881/commits/f54421062e7d54403ed6ee9d83eae4e489315b7b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gpsoauth/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gpsoauth/default.nix b/pkgs/development/python-modules/gpsoauth/default.nix
index 68f1cf8244b0..aaf113cf2230 100644
--- a/pkgs/development/python-modules/gpsoauth/default.nix
+++ b/pkgs/development/python-modules/gpsoauth/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "gpsoauth";
-  version = "2.0.0";
+  version = "3.0.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-njt2WmpOA2TewbxBV70+1+XsMGZYnihdC0aYaRCqa9I=";
+    hash = "sha256-v66Ea2wxBAY+rM3yV6thxttpY+RmQVvfH3sNN2rDUBQ=";
   };
 
   nativeBuildInputs = [
