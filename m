From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] python3Packages.confight: add changelog to meta
Date: Sat, 24 Oct 2026 10:06:53 +0000
Message-ID: <578250.patch.e61842657a66@nixpkgs.nixlore.dev>
In-Reply-To: <578250@nixpkgs.nixlore.dev>
References: <578250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578250/commits/e61842657a66172c4fa961c46bd844f27188e6d1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/confight/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/confight/default.nix b/pkgs/development/python-modules/confight/default.nix
index 959a0a4c831e..d4b0684d2be0 100644
--- a/pkgs/development/python-modules/confight/default.nix
+++ b/pkgs/development/python-modules/confight/default.nix
@@ -26,9 +26,10 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python context manager for managing pid files";
-    mainProgram = "confight";
     homepage = "https://github.com/avature/confight";
+    changelog = "https://github.com/Avature/confight/releases/tag/${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ mkg20001 ];
+    mainProgram = "confight";
   };
 }
