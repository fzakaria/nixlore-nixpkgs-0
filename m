From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.comet-ml: 3.54.0 -> 3.54.1
Date: Thu, 20 Nov 2025 04:58:55 +0000
Message-ID: <463376.patch.0cbcc497f55f@nixpkgs.nixlore.dev>
In-Reply-To: <463376@nixpkgs.nixlore.dev>
References: <463376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463376/commits/0cbcc497f55fa47b4638024c1713c881ac98b8ae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/comet-ml/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/comet-ml/default.nix b/pkgs/development/python-modules/comet-ml/default.nix
index d432b793f639..13b0b81d491e 100644
--- a/pkgs/development/python-modules/comet-ml/default.nix
+++ b/pkgs/development/python-modules/comet-ml/default.nix
@@ -23,12 +23,12 @@
 
 buildPythonPackage rec {
   pname = "comet-ml";
-  version = "3.54.0";
+  version = "3.54.1";
 
   src = fetchPypi {
     pname = "comet_ml";
     inherit version;
-    hash = "sha256-ETcRFf1wPGYrbkjknTt5omqVC4/NhhbFkCpELuY54Y0=";
+    hash = "sha256-8FL72YEo/OrzN6nehu3Fw4P7UiQWJLHGCUf1fRv1TaI=";
   };
 
   pyproject = true;
