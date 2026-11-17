From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] python3Packages.dbus-fast: pin to pytest 9.1
Date: Tue, 17 Nov 2026 09:43:17 +0000
Message-ID: <589427.patch.36e4e403f9de@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/36e4e403f9de9f552fe26f1b8542d0ba089403e8
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unset options now error out on pytest 9.2.
---
 pkgs/development/python-modules/dbus-fast/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dbus-fast/default.nix b/pkgs/development/python-modules/dbus-fast/default.nix
index eb6afe141fd3..00b07bd550fa 100644
--- a/pkgs/development/python-modules/dbus-fast/default.nix
+++ b/pkgs/development/python-modules/dbus-fast/default.nix
@@ -5,7 +5,7 @@
   dbus,
   fetchFromGitHub,
   poetry-core,
-  pytest,
+  pytest_9_1,
   pytest-asyncio,
   pytest-codspeed,
   pytest-cov-stub,
@@ -42,7 +42,7 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     dbus
-    pytest
+    pytest_9_1
     pytest-asyncio
     pytest-codspeed
     pytest-cov-stub
