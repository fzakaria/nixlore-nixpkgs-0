From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.djangoql: 0.18.0 -> 0.19.1
Date: Wed, 28 Jan 2026 22:10:08 +0000
Message-ID: <484877.patch.9eb142c0786a@nixpkgs.nixlore.dev>
In-Reply-To: <484877@nixpkgs.nixlore.dev>
References: <484877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484877/commits/9eb142c0786ae271518c82c05749ae4220ce27bf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/djangoql/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/djangoql/default.nix b/pkgs/development/python-modules/djangoql/default.nix
index 3f0eba9b0cd0..e654fbbc6df1 100644
--- a/pkgs/development/python-modules/djangoql/default.nix
+++ b/pkgs/development/python-modules/djangoql/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "djangoql";
-  version = "0.18.0";
+  version = "0.19.1";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-x8KJ08BLKLRD42uqIW/FSFf3V6TFNXLTyWaoCr5Zb78=";
+    hash = "sha256-vOCdUoV4V7InRPkyQfFtXGKhsRing04civoUvruWTu4=";
   };
 
   propagatedBuildInputs = [ ply ];
