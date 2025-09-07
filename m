From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.psautohint: 2.4.0 -> 2.4.1a0
Date: Sun, 07 Sep 2025 02:36:19 +0000
Message-ID: <440809.patch.0a6d5f7e0125@nixpkgs.nixlore.dev>
In-Reply-To: <440809@nixpkgs.nixlore.dev>
References: <440809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440809/commits/0a6d5f7e012501d33ff2ef46d14db795aa747dfd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/psautohint/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/psautohint/default.nix b/pkgs/development/python-modules/psautohint/default.nix
index d6489aa0f97b..97e2a5800886 100644
--- a/pkgs/development/python-modules/psautohint/default.nix
+++ b/pkgs/development/python-modules/psautohint/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "psautohint";
-  version = "2.4.0";
+  version = "2.4.1a0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "adobe-type-tools";
     repo = "psautohint";
     rev = "v${version}";
-    sha256 = "125nx7accvbk626qlfar90va1995kp9qfrz6a978q4kv2kk37xai";
+    sha256 = "sha256-CH0pGJeb7AXP+1s1tPL/NtM6aXY8NPV0jux+hoQNgNA=";
     fetchSubmodules = true; # data dir for tests
   };
 
