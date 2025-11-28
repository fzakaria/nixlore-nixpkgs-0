From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.datetime: 5.5 -> 6.0
Date: Fri, 28 Nov 2025 16:23:55 +0000
Message-ID: <465978.patch.9101fe370327@nixpkgs.nixlore.dev>
In-Reply-To: <465978@nixpkgs.nixlore.dev>
References: <465978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465978/commits/9101fe3703273dc96cb300874a842502766fd721
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datetime/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/datetime/default.nix b/pkgs/development/python-modules/datetime/default.nix
index 3cedae446d84..af5a9c92085a 100644
--- a/pkgs/development/python-modules/datetime/default.nix
+++ b/pkgs/development/python-modules/datetime/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "datetime";
-  version = "5.5";
+  version = "6.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "zopefoundation";
     repo = "datetime";
     tag = version;
-    hash = "sha256-VgIEpa3WpxfIUpBjXMor/xEEu+sp7z/EsLYEvU0RzWk=";
+    hash = "sha256-bxFdj9B0LUbnn/q5RcO3tBwqAMMl3Ovom036y0yfUbE=";
   };
 
   propagatedBuildInputs = [
