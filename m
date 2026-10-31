From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.home-connect-async: 0.8.6 -> 0.8.8
Date: Sat, 31 Oct 2026 10:56:15 +0000
Message-ID: <581345.patch.6b849bd35c77@nixpkgs.nixlore.dev>
In-Reply-To: <581345@nixpkgs.nixlore.dev>
References: <581345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581345/commits/6b849bd35c770c9489ebe2b1baa53521e89bc5c6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/home-connect-async/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/home-connect-async/default.nix b/pkgs/development/python-modules/home-connect-async/default.nix
index 4abecad5d16c..7b20cd1c5b95 100644
--- a/pkgs/development/python-modules/home-connect-async/default.nix
+++ b/pkgs/development/python-modules/home-connect-async/default.nix
@@ -13,13 +13,13 @@
 
 buildPythonPackage rec {
   pname = "home-connect-async";
-  version = "0.8.6";
+  version = "0.8.8";
   pyproject = true;
 
   src = fetchPypi {
     pname = "home_connect_async";
     inherit version;
-    hash = "sha256-4iF63TqmT47nHGJd9H4D6SnzclToj5S5Z/pm4YxbvQA=";
+    hash = "sha256-Iy0W0dVakaboyteEhVAvmGWkqjpFFaK4DrRuGsqiE3s=";
   };
 
   build-system = [
