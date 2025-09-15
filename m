From: "Radik Islamov" <mail@vizqq.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.quantile-forest: 1.4.0 -> 1.4.1
Date: Mon, 15 Sep 2025 17:44:25 +0000
Message-ID: <443222.patch.179df3530033@nixpkgs.nixlore.dev>
In-Reply-To: <443222@nixpkgs.nixlore.dev>
References: <443222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443222/commits/179df3530033853e2e9bb4b38c8dd620f0e69751
X-GitHub-Login: ViZiD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/quantile-forest/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/quantile-forest/default.nix b/pkgs/development/python-modules/quantile-forest/default.nix
index 39e1b01cdbcc..dff7aff4989a 100644
--- a/pkgs/development/python-modules/quantile-forest/default.nix
+++ b/pkgs/development/python-modules/quantile-forest/default.nix
@@ -16,16 +16,16 @@
 
 buildPythonPackage rec {
   pname = "quantile-forest";
-  version = "1.4.0";
+  version = "1.4.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "zillow";
     repo = "quantile-forest";
     tag = "v${version}";
-    hash = "sha256-VzHGjV2WWCebUh3UINFi4DbrXBnZXVK2GQtcJb0oKoM=";
+    hash = "sha256-KNHp6/TUy7Aof3P4TNGpsRlNVePrHEc4HFvMqyr4gPg=";
   };
 
   build-system = [
