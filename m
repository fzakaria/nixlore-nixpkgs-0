From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinx-lv2-theme: 1.4.2 -> 1.4.6
Date: Fri, 14 Nov 2025 02:29:52 +0000
Message-ID: <461443.patch.7552a73baad3@nixpkgs.nixlore.dev>
In-Reply-To: <461443@nixpkgs.nixlore.dev>
References: <461443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461443/commits/7552a73baad3cc61fca165c2771f074c7fe8f5e2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sphinx-lv2-theme/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-lv2-theme/default.nix b/pkgs/development/python-modules/sphinx-lv2-theme/default.nix
index 47689da31158..b921984f7e74 100644
--- a/pkgs/development/python-modules/sphinx-lv2-theme/default.nix
+++ b/pkgs/development/python-modules/sphinx-lv2-theme/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "sphinx-lv2-theme";
-  version = "1.4.2";
+  version = "1.4.6";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "LV2";
     repo = "sphinx_lv2_theme";
     rev = "v${version}";
-    hash = "sha256-x3h2hOQIyzOmnh58WMHjuOARdML1sDiVAf7m0YghhJ4=";
+    hash = "sha256-WOunukFWa4AMrLpeKjuvmFT+3GhCzV3k/hl4mQXN0GQ=";
   };
 
   build-system = [ setuptools ];
