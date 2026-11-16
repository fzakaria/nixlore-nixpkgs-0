From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.actron-neo-api: 0.5.16 -> 0.5.17
Date: Mon, 16 Nov 2026 05:27:23 +0000
Message-ID: <588902.patch.6b8c4d6a62f0@nixpkgs.nixlore.dev>
In-Reply-To: <588902@nixpkgs.nixlore.dev>
References: <588902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588902/commits/6b8c4d6a62f04ea855a88c5fbcdf26e6ca765e35
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/actron-neo-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/actron-neo-api/default.nix b/pkgs/development/python-modules/actron-neo-api/default.nix
index d06af4ba52a0..fdf31d094f52 100644
--- a/pkgs/development/python-modules/actron-neo-api/default.nix
+++ b/pkgs/development/python-modules/actron-neo-api/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "actron-neo-api";
-  version = "0.5.16";
+  version = "0.5.17";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kclif9";
     repo = "actronneoapi";
     tag = "v${version}";
-    hash = "sha256-2iMZVWXC1LK4zh7CtWbtFnipj47lwOGMKWyslpIIaUE=";
+    hash = "sha256-H4pT6gQXsjuM3fTQ1VUvg9HpZwlaAH+sTth2l2fE4yo=";
   };
 
   build-system = [
