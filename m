From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyrituals: 0.0.6 -> 0.0.7
Date: Fri, 05 Sep 2025 05:51:17 +0000
Message-ID: <440328.patch.d7d4df2d7324@nixpkgs.nixlore.dev>
In-Reply-To: <440328@nixpkgs.nixlore.dev>
References: <440328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440328/commits/d7d4df2d7324a03e08719675a704ab754582a0a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyrituals/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyrituals/default.nix b/pkgs/development/python-modules/pyrituals/default.nix
index 06bb22893dbc..1a4d47a45f33 100644
--- a/pkgs/development/python-modules/pyrituals/default.nix
+++ b/pkgs/development/python-modules/pyrituals/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "pyrituals";
-  version = "0.0.6";
+  version = "0.0.7";
   format = "pyproject";
   disabled = pythonOlder "3.8";
 
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "milanmeu";
     repo = "pyrituals";
     rev = version;
-    sha256 = "0ynjz7khp67bwxjp580w3zijxr9yn44nmnbvkxjxq9scyb2mjf6g";
+    sha256 = "sha256-nCyfwOONtpwRLFq3crRacmrWef6J3mOfKz4fvkOcb3g=";
   };
 
   nativeBuildInputs = [ setuptools ];
