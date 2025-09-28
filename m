From: "Moritz Hedtke" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/26] Fix
Date: Sun, 28 Sep 2025 16:08:12 +0000
Message-ID: <446934.patch.981cd6a8ab93@nixpkgs.nixlore.dev>
In-Reply-To: <446934@nixpkgs.nixlore.dev>
References: <446934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446934/commits/981cd6a8ab93a75ebde5f018440ba219d0830793
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ponytail/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/ponytail/default.nix b/pkgs/development/python-modules/ponytail/default.nix
index 3b7cd172abb4..820003c06203 100644
--- a/pkgs/development/python-modules/ponytail/default.nix
+++ b/pkgs/development/python-modules/ponytail/default.nix
@@ -14,6 +14,7 @@
   pygobject3,
   pyatspi,
   pycairo,
+  dbus-python,
 }:
 
 buildPythonPackage rec {
@@ -67,6 +68,7 @@ build-backend = "setuptools.build_meta"
     pygobject3
     pyatspi
     pycairo
+    dbus-python
   ];
 
   meta = with lib; {
