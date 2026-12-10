From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python3Packages.grpcio-health-checking: 1.85.1 -> 1.86.0
Date: Thu, 10 Dec 2026 03:54:44 +0000
Message-ID: <600140.patch.d6e6fe11d39a@nixpkgs.nixlore.dev>
In-Reply-To: <600140@nixpkgs.nixlore.dev>
References: <600140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600140/commits/d6e6fe11d39abd4297abec98f542290ce9983e87
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210035444.VzmrrQrRTP2TDVzs6HEOQ40WR56gRInyXNXcXRq22yE@z>

---
 .../python-modules/grpcio-health-checking/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/grpcio-health-checking/default.nix b/pkgs/development/python-modules/grpcio-health-checking/default.nix
index 0554e7d8c0d2..0b1dd077f8b4 100644
--- a/pkgs/development/python-modules/grpcio-health-checking/default.nix
+++ b/pkgs/development/python-modules/grpcio-health-checking/default.nix
@@ -11,13 +11,13 @@
 # nixpkgs-update: no auto update
 buildPythonPackage rec {
   pname = "grpcio-health-checking";
-  version = "1.85.1";
+  version = "1.86.0";
   format = "setuptools";
 
   src = fetchPypi {
     pname = "grpcio_health_checking";
     inherit version;
-    hash = "sha256-k6XuspJiFllJsy/aqGUF8RAY0bgWE4LuNzqFUwsR0oE=";
+    hash = "sha256-OjAlRDSFh7SQGrHjSI4FW0uhQKqXWVNa6wL8McPqmD4=";
   };
 
   propagatedBuildInputs = [
