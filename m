From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.pytransportnswv2: remove disabled
Date: Wed, 08 Oct 2025 22:29:52 +0000
Message-ID: <450095.patch.e05a67df609b@nixpkgs.nixlore.dev>
In-Reply-To: <450095@nixpkgs.nixlore.dev>
References: <450095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450095/commits/e05a67df609bc350e22e6aaee3881d7e63ad8ee0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytransportnswv2/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/pytransportnswv2/default.nix b/pkgs/development/python-modules/pytransportnswv2/default.nix
index 09ac6aa0efca..22dc7675d709 100644
--- a/pkgs/development/python-modules/pytransportnswv2/default.nix
+++ b/pkgs/development/python-modules/pytransportnswv2/default.nix
@@ -4,7 +4,6 @@
   fetchPypi,
   gtfs-realtime-bindings,
   httpx,
-  pythonOlder,
   requests,
   setuptools,
 }:
@@ -14,8 +13,6 @@ buildPythonPackage rec {
   version = "2.0.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchPypi {
     pname = "PyTransportNSWv2";
     inherit version;
