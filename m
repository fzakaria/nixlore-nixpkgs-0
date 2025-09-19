From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sectools: 1.4.4 -> 1.5.0
Date: Fri, 19 Sep 2025 22:21:32 +0000
Message-ID: <444453.patch.d47d1f74175f@nixpkgs.nixlore.dev>
In-Reply-To: <444453@nixpkgs.nixlore.dev>
References: <444453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444453/commits/d47d1f74175f36de1e88efdfdad6490a3fcd32e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sectools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sectools/default.nix b/pkgs/development/python-modules/sectools/default.nix
index 2dfd890a3376..df798b3f38df 100644
--- a/pkgs/development/python-modules/sectools/default.nix
+++ b/pkgs/development/python-modules/sectools/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "sectools";
-  version = "1.4.4";
+  version = "1.5.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "p0dalirius";
     repo = "sectools";
     tag = version;
-    hash = "sha256-dI0zokmndMZ4C7aX73WOdyXvOjCQJzZU6C1uXDt97Vg=";
+    hash = "sha256-P0ixL6zdEcvL7KKbr1LcJyd8mqPZrwklspJmZ/KokEA=";
   };
 
   nativeBuildInputs = [ setuptools ];
