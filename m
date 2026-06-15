From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.geotorch: 0.3.0 -> 0.4.0
Date: Mon, 15 Jun 2026 03:35:13 +0000
Message-ID: <531861.patch.2c2a22157ae7@nixpkgs.nixlore.dev>
In-Reply-To: <531861@nixpkgs.nixlore.dev>
References: <531861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531861/commits/2c2a22157ae77c12c6e7dfc36ba9d9a509be38f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/geotorch/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/geotorch/default.nix b/pkgs/development/python-modules/geotorch/default.nix
index 12c4e14c5941..68f3502308de 100644
--- a/pkgs/development/python-modules/geotorch/default.nix
+++ b/pkgs/development/python-modules/geotorch/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "geotorch";
-  version = "0.3.0";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lezcano";
     repo = "geotorch";
     tag = version;
-    hash = "sha256-kkn0PZzQRodXCeX3RcajVvrp1TrhSVgKYwyJGAMuvLM=";
+    hash = "sha256-mMVgN8ZmedSz5VxAAE7vdvmZXiP5y3GkO60o5hCSHn8=";
   };
 
   build-system = [ setuptools ];
