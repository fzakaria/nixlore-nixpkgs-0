From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cantools: 41.0.2 -> 41.1.1
Date: Sat, 21 Feb 2026 09:28:04 +0000
Message-ID: <492711.patch.37401f7fa07e@nixpkgs.nixlore.dev>
In-Reply-To: <492711@nixpkgs.nixlore.dev>
References: <492711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492711/commits/37401f7fa07ec79c2cba433c928cbae8b21e9111
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cantools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cantools/default.nix b/pkgs/development/python-modules/cantools/default.nix
index ab223979d0d8..5d0f4a68008a 100644
--- a/pkgs/development/python-modules/cantools/default.nix
+++ b/pkgs/development/python-modules/cantools/default.nix
@@ -18,12 +18,12 @@
 
 buildPythonPackage rec {
   pname = "cantools";
-  version = "41.0.2";
+  version = "41.1.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-XJGmbl4DpKxXJ/ICB98dpWgXSKFUwryF71Mv754BCdE=";
+    hash = "sha256-cMZk7kpca7JqbC/o3GjKCYbJowQdRD1NZwL14vLeXeg=";
   };
 
   build-system = [
