From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.returns: 0.29.0 -> 0.30.0
Date: Wed, 28 Oct 2026 11:45:48 +0000
Message-ID: <580016.patch.53c431dc02f0@nixpkgs.nixlore.dev>
In-Reply-To: <580016@nixpkgs.nixlore.dev>
References: <580016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580016/commits/53c431dc02f0135392812049d45b7f5b30c21022
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/returns/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/returns/default.nix b/pkgs/development/python-modules/returns/default.nix
index 9e4c7e2ee83c..a1a0f2430c90 100644
--- a/pkgs/development/python-modules/returns/default.nix
+++ b/pkgs/development/python-modules/returns/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "returns";
-  version = "0.29.0";
+  version = "0.30.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dry-python";
     repo = "returns";
     tag = version;
-    hash = "sha256-xCdCZtbo1AmBeKdY4CeQdK8s+23EfTyQa5o78j1+yVw=";
+    hash = "sha256-lU2h1QcbK4sIbjvM64s4MLcOk3B4I+CF91+IJGCGwQM=";
   };
 
   nativeBuildInputs = [ poetry-core ];
