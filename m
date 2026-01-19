From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/47] python3Packages.pillow: remove superfluous pythonOlder
Date: Mon, 19 Jan 2026 15:53:32 +0000
Message-ID: <481668.patch.ca2a035c3165@nixpkgs.nixlore.dev>
In-Reply-To: <481668@nixpkgs.nixlore.dev>
References: <481668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481668/commits/ca2a035c31650f2fe5de85892e098c1d681fb469
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pillow/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/pillow/default.nix b/pkgs/development/python-modules/pillow/default.nix
index 04a1ef8b6369..7e7fef0ee281 100644
--- a/pkgs/development/python-modules/pillow/default.nix
+++ b/pkgs/development/python-modules/pillow/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
 
   # build-system
@@ -26,7 +25,6 @@
   # optional dependencies
   defusedxml,
   olefile,
-  typing-extensions,
 
   # tests
   numpy,
@@ -100,7 +98,6 @@ buildPythonPackage rec {
   optional-dependencies = {
     fpx = [ olefile ];
     mic = [ olefile ];
-    typing = lib.optionals (pythonOlder "3.10") [ typing-extensions ];
     xmp = [ defusedxml ];
   };
 
