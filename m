From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysrdaligateway: 0.21.1 -> 0.21.2
Date: Mon, 07 Dec 2026 16:34:55 +0000
Message-ID: <598817.patch.7bfae2a82cbb@nixpkgs.nixlore.dev>
In-Reply-To: <598817@nixpkgs.nixlore.dev>
References: <598817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598817/commits/7bfae2a82cbb4a9ab772be54332f7de1084646ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysrdaligateway/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysrdaligateway/default.nix b/pkgs/development/python-modules/pysrdaligateway/default.nix
index f84a5b6234fb..20a7c0db02e2 100644
--- a/pkgs/development/python-modules/pysrdaligateway/default.nix
+++ b/pkgs/development/python-modules/pysrdaligateway/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pysrdaligateway";
-  version = "0.21.1";
+  version = "0.21.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "maginawin";
     repo = "PySrDaliGateway";
     tag = "v${version}";
-    hash = "sha256-5SrCCl5fNTwuWpOk2DW5RNQFgiSgbze3J/BMgcuL/6k=";
+    hash = "sha256-2egjrgFscu9IZsBq2bxal/anL75ZBqy7Qk4d7RWehtk=";
   };
 
   build-system = [ setuptools ];
