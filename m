From: "f" <socials.fl@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] vncdotool: 1.2.0 -> 1.3.0
Date: Thu, 23 Apr 2026 19:05:50 +0000
Message-ID: <512872.patch.33dc84890723@nixpkgs.nixlore.dev>
In-Reply-To: <512872@nixpkgs.nixlore.dev>
References: <512872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512872/commits/33dc84890723db877ae9ae80379209e129939fae
X-GitHub-Login: crbyxwpzfl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vncdotool/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/vncdotool/default.nix b/pkgs/development/python-modules/vncdotool/default.nix
index 5bfb05292676..3bd7a0c85e5b 100644
--- a/pkgs/development/python-modules/vncdotool/default.nix
+++ b/pkgs/development/python-modules/vncdotool/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   pexpect,
   pillow,
-  pycryptodomex,
+  cryptography,
   pytestCheckHook,
   pyvirtualdisplay,
   setuptools,
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "vncdotool";
-  version = "1.2.0";
+  version = "1.3.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -21,14 +21,14 @@ buildPythonPackage rec {
     owner = "sibson";
     repo = "vncdotool";
     tag = "v${version}";
-    hash = "sha256-QrD6z/g85FwaZCJ1PRn8CBKCOQcbVjQ9g0NpPIxguqk=";
+    hash = "sha256-CXxuaAi/B7NiGp1dhhe7iBw0qOdPfsKg7zMMwavGCW8=";
   };
 
   nativeBuildInputs = [ setuptools ];
 
   propagatedBuildInputs = [
     pillow
-    pycryptodomex
+    cryptography
     twisted
   ];
 
