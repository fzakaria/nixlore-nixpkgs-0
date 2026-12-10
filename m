From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python3Packages.grpcio-testing: 1.85.1 -> 1.86.0
Date: Thu, 10 Dec 2026 03:54:45 +0000
Message-ID: <600140.patch.fee70adb80ec@nixpkgs.nixlore.dev>
In-Reply-To: <600140@nixpkgs.nixlore.dev>
References: <600140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600140/commits/fee70adb80ecadf2df488b4cfd0fa9532430419a
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210035445.PzSiuwf9L0eeeo--KzdANemnX11Ztj7OVmgWWUVITpQ@z>

---
 pkgs/development/python-modules/grpcio-testing/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/grpcio-testing/default.nix b/pkgs/development/python-modules/grpcio-testing/default.nix
index e967466f97ef..b102fa2a52a2 100644
--- a/pkgs/development/python-modules/grpcio-testing/default.nix
+++ b/pkgs/development/python-modules/grpcio-testing/default.nix
@@ -12,13 +12,13 @@
 # nixpkgs-update: no auto update
 buildPythonPackage rec {
   pname = "grpcio-testing";
-  version = "1.85.1";
+  version = "1.86.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "grpcio_testing";
     inherit version;
-    hash = "sha256-ebWi9Udie3FOZHcI4h7NF0h0AEnGGi7OyPceVKDftWY=";
+    hash = "sha256-VGHMB1oTYEO0v02m/3U6y0MJ5NCOsxluVj9HdPXjUHQ=";
   };
 
   postPatch = ''
