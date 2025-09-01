From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tcxparser: 2.4.0-r1 -> 2.4.0
Date: Mon, 01 Sep 2025 20:25:13 +0000
Message-ID: <439313.patch.5c0595c96d68@nixpkgs.nixlore.dev>
In-Reply-To: <439313@nixpkgs.nixlore.dev>
References: <439313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439313/commits/5c0595c96d68699ec238be6700d00c724d19e00c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tcxparser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tcxparser/default.nix b/pkgs/development/python-modules/tcxparser/default.nix
index 97b1e8d97c79..5c06e2f83bf0 100644
--- a/pkgs/development/python-modules/tcxparser/default.nix
+++ b/pkgs/development/python-modules/tcxparser/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "tcxparser";
-  version = "2.4.0-r1";
+  version = "2.4.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "vkurup";
     repo = "python-tcxparser";
     tag = version;
-    hash = "sha256-lQczTuxmxu4nCPJsgblrW2RXST7kvhtPnscemwXCx0Y=";
+    hash = "sha256-YZgzvwRy47MOTClAeJhzD6kZhGgCeVSGko6LgR/Uy0o=";
   };
 
   build-system = [
