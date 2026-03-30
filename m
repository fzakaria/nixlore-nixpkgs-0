From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.home-connect-async: 0.8.3 -> 0.8.4
Date: Mon, 30 Mar 2026 03:28:21 +0000
Message-ID: <504876.patch.73b8f4f1cfb6@nixpkgs.nixlore.dev>
In-Reply-To: <504876@nixpkgs.nixlore.dev>
References: <504876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504876/commits/73b8f4f1cfb6e6115b454468e9c4bfcc8dd19eb5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/home-connect-async/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/home-connect-async/default.nix b/pkgs/development/python-modules/home-connect-async/default.nix
index 283eae7a23a4..9601cfeddba8 100644
--- a/pkgs/development/python-modules/home-connect-async/default.nix
+++ b/pkgs/development/python-modules/home-connect-async/default.nix
@@ -13,13 +13,13 @@
 
 buildPythonPackage rec {
   pname = "home-connect-async";
-  version = "0.8.3";
+  version = "0.8.4";
   pyproject = true;
 
   src = fetchPypi {
     pname = "home_connect_async";
     inherit version;
-    hash = "sha256-G+mHXNbqU0pgqpvGfKmn6CrwZOhRG76m57eHimgN17s=";
+    hash = "sha256-iwLTXcb5Pb8pvFNIdBw+HBkauM4L9a5LmHKJO7HPUPc=";
   };
 
   build-system = [
