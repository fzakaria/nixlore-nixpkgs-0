From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.smbus2: 0.5.0 -> 0.6.0
Date: Thu, 25 Dec 2025 07:53:41 +0000
Message-ID: <474028.patch.79d9f69554a3@nixpkgs.nixlore.dev>
In-Reply-To: <474028@nixpkgs.nixlore.dev>
References: <474028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474028/commits/79d9f69554a343f843b34746e890c7f84c727e2c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/smbus2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/smbus2/default.nix b/pkgs/development/python-modules/smbus2/default.nix
index c6f91764ece9..40f5cdfe42ec 100644
--- a/pkgs/development/python-modules/smbus2/default.nix
+++ b/pkgs/development/python-modules/smbus2/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "smbus2";
-  version = "0.5.0";
+  version = "0.6.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "kplindegaard";
     repo = "smbus2";
     tag = version;
-    hash = "sha256-3ZAjviVLO/c27NzrPcWf6RlZYclYkmUmOskTP9TVbNM=";
+    hash = "sha256-GoXSDUmMnrJAfQ8EfCP5bdkq5g0nKLRHcvou5c6vZGU=";
   };
 
   nativeCheckInputs = [ pytestCheckHook ];
