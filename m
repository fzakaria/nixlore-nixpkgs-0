From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.asyncua: update build-system
Date: Sat, 27 Sep 2025 08:42:48 +0000
Message-ID: <446578.patch.59c0e446b3de@nixpkgs.nixlore.dev>
In-Reply-To: <446578@nixpkgs.nixlore.dev>
References: <446578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446578/commits/59c0e446b3de3423071b36c01ad06be6cdfe6302
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asyncua/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asyncua/default.nix b/pkgs/development/python-modules/asyncua/default.nix
index 6e77e4b1d1b2..f208334661a6 100644
--- a/pkgs/development/python-modules/asyncua/default.nix
+++ b/pkgs/development/python-modules/asyncua/default.nix
@@ -6,6 +6,7 @@
   buildPythonPackage,
   cryptography,
   fetchFromGitHub,
+  hatchling,
   pyopenssl,
   pytest-asyncio_0_21,
   pytest-mock,
@@ -14,7 +15,6 @@
   pythonAtLeast,
   pythonOlder,
   pytz,
-  setuptools,
   sortedcontainers,
   typing-extensions,
 }:
@@ -41,7 +41,7 @@ buildPythonPackage rec {
       --replace-fail "tools/" "$out/bin/"
   '';
 
-  build-system = [ setuptools ];
+  build-system = [ hatchling ];
 
   dependencies = [
     aiofiles
