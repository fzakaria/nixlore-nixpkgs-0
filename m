From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python313Packages.pyoprf: add new dependencies
Date: Tue, 02 Sep 2025 15:45:39 +0000
Message-ID: <439603.patch.96258eb7cd5a@nixpkgs.nixlore.dev>
In-Reply-To: <439603@nixpkgs.nixlore.dev>
References: <439603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439603/commits/96258eb7cd5ab6b04280b6ddaf33f836159d8a11
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyoprf/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/pyoprf/default.nix b/pkgs/development/python-modules/pyoprf/default.nix
index 317533daa588..f7f525034e79 100644
--- a/pkgs/development/python-modules/pyoprf/default.nix
+++ b/pkgs/development/python-modules/pyoprf/default.nix
@@ -4,7 +4,11 @@
   buildPythonPackage,
   liboprf,
   setuptools,
+  ble-serial,
+  pyserial,
+  pyserial-asyncio,
   pysodium,
+  pyudev,
   securestring,
   pytestCheckHook,
 }:
@@ -32,7 +36,11 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   dependencies = [
+    ble-serial
+    pyserial
+    pyserial-asyncio
     pysodium
+    pyudev
     securestring
   ];
 
