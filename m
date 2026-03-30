From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/76] python3Packages.home-connect-async: 0.8.3 -> 0.8.5
Date: Mon, 30 Mar 2026 05:27:15 +0000
Message-ID: <504899.patch.7850e8a882a7@nixpkgs.nixlore.dev>
In-Reply-To: <504899@nixpkgs.nixlore.dev>
References: <504899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504899/commits/7850e8a882a7ca5a21ee1593ee6a45530e9f7200
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/home-connect-async/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/home-connect-async/default.nix b/pkgs/development/python-modules/home-connect-async/default.nix
index 283eae7a23a4..a149c84cbfd7 100644
--- a/pkgs/development/python-modules/home-connect-async/default.nix
+++ b/pkgs/development/python-modules/home-connect-async/default.nix
@@ -13,13 +13,13 @@
 
 buildPythonPackage rec {
   pname = "home-connect-async";
-  version = "0.8.3";
+  version = "0.8.5";
   pyproject = true;
 
   src = fetchPypi {
     pname = "home_connect_async";
     inherit version;
-    hash = "sha256-G+mHXNbqU0pgqpvGfKmn6CrwZOhRG76m57eHimgN17s=";
+    hash = "sha256-LiBBE9AiyMWipQKtHsOZ5rfqOgB75flrJYtU1oAw+hs=";
   };
 
   build-system = [
