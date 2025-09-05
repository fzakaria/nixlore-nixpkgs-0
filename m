From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fasteners: 0.19 -> 0.20
Date: Fri, 05 Sep 2025 17:09:44 +0000
Message-ID: <440473.patch.66ad20f4b4fe@nixpkgs.nixlore.dev>
In-Reply-To: <440473@nixpkgs.nixlore.dev>
References: <440473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440473/commits/66ad20f4b4fe097d4a5ede1d555dda0c6c1829fc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fasteners/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fasteners/default.nix b/pkgs/development/python-modules/fasteners/default.nix
index 730fa02b7204..f61cb7275e61 100644
--- a/pkgs/development/python-modules/fasteners/default.nix
+++ b/pkgs/development/python-modules/fasteners/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "fasteners";
-  version = "0.19";
+  version = "0.20";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "harlowja";
     repo = "fasteners";
     tag = version;
-    hash = "sha256-XFa1ItFqkSYE940p/imWFp5e9gS6n+D1uM6Cj+Vzmmg=";
+    hash = "sha256-h8hlx3yl1+EgqCGE02O+wLejwxgJ5ZOs6nPrYUtHwn0=";
   };
 
   nativeBuildInputs = [ setuptools ];
