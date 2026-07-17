From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jianpu-ly: 1.889 -> 1.891
Date: Fri, 17 Jul 2026 17:37:24 +0000
Message-ID: <543002.patch.1f47168b4cae@nixpkgs.nixlore.dev>
In-Reply-To: <543002@nixpkgs.nixlore.dev>
References: <543002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543002/commits/1f47168b4cae16e0fa840561ba9c764895d0a761
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jianpu-ly/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jianpu-ly/default.nix b/pkgs/development/python-modules/jianpu-ly/default.nix
index d4f6bd39dc1b..198e1795639d 100644
--- a/pkgs/development/python-modules/jianpu-ly/default.nix
+++ b/pkgs/development/python-modules/jianpu-ly/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "jianpu-ly";
-  version = "1.889";
+  version = "1.891";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) version;
     pname = "jianpu_ly";
-    hash = "sha256-BrrpRD30Ch0L6kMUPSEkrReB5kafplIb1Bg9Vmp3r9A=";
+    hash = "sha256-FFoGvJ/HEESk6tI1oYIq3Ilbsojrt1Pf/Bpu4WR79jw=";
   };
 
   build-system = [ setuptools ];
