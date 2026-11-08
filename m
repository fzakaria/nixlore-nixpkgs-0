From: "scraptux" <git@thomasjasny.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python3Packages.grpcio-health-checking: 1.84.1 -> 1.85.1
Date: Sun, 08 Nov 2026 09:31:21 +0000
Message-ID: <584878.patch.fba2bf8d2143@nixpkgs.nixlore.dev>
In-Reply-To: <584878@nixpkgs.nixlore.dev>
References: <584878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584878/commits/fba2bf8d2143b0d57fe68ff5e04f62fbd74b1a83
X-GitHub-Login: scraptux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/grpcio-health-checking/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/grpcio-health-checking/default.nix b/pkgs/development/python-modules/grpcio-health-checking/default.nix
index 40b1e3bcb11f..0554e7d8c0d2 100644
--- a/pkgs/development/python-modules/grpcio-health-checking/default.nix
+++ b/pkgs/development/python-modules/grpcio-health-checking/default.nix
@@ -11,13 +11,13 @@
 # nixpkgs-update: no auto update
 buildPythonPackage rec {
   pname = "grpcio-health-checking";
-  version = "1.84.1";
+  version = "1.85.1";
   format = "setuptools";
 
   src = fetchPypi {
     pname = "grpcio_health_checking";
     inherit version;
-    hash = "sha256-97211YZc8qZlH/wcyDdfypVVV/cvrFkCy09STQndZOo=";
+    hash = "sha256-k6XuspJiFllJsy/aqGUF8RAY0bgWE4LuNzqFUwsR0oE=";
   };
 
   propagatedBuildInputs = [
