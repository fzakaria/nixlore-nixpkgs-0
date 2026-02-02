From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.dsinternals: 1.2.4 -> 1.2.5
Date: Mon, 02 Feb 2026 05:59:48 +0000
Message-ID: <486167.patch.5690d9ee3149@nixpkgs.nixlore.dev>
In-Reply-To: <486167@nixpkgs.nixlore.dev>
References: <486167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486167/commits/5690d9ee31495f5dcebb7de43e3ea2ff4110f04e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dsinternals/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dsinternals/default.nix b/pkgs/development/python-modules/dsinternals/default.nix
index 2313dd9d3275..8b6e4dfc9d01 100644
--- a/pkgs/development/python-modules/dsinternals/default.nix
+++ b/pkgs/development/python-modules/dsinternals/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "dsinternals";
-  version = "1.2.4";
+  version = "1.2.5";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "p0dalirius";
     repo = "pydsinternals";
     rev = version;
-    hash = "sha256-C1ar9c4F4WI5ICX7PJe8FzVwK8bxZds+kMBpttEp9Ko=";
+    hash = "sha256-ZbYHO7It7R/Zh2dykTa4Ha4m2eyt9zkCzPyc/j79v6A=";
   };
 
   propagatedBuildInputs = [
