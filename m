From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mpfshell: remove meta with lib
Date: Sun, 24 Aug 2025 13:30:45 +0000
Message-ID: <436473.patch.5c08aa0a0148@nixpkgs.nixlore.dev>
In-Reply-To: <436473@nixpkgs.nixlore.dev>
References: <436473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436473/commits/5c08aa0a01481034d922148d1536bd3cc9814348
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpfshell/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mp/mpfshell/package.nix b/pkgs/by-name/mp/mpfshell/package.nix
index 39371525a234..25f23bddd6bc 100644
--- a/pkgs/by-name/mp/mpfshell/package.nix
+++ b/pkgs/by-name/mp/mpfshell/package.nix
@@ -28,10 +28,10 @@ python3Packages.buildPythonPackage {
   doCheck = false;
   pythonImportsCheck = [ "mp.mpfshell" ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/wendlers/mpfshell";
     description = "Simple shell based file explorer for ESP8266 Micropython based devices";
     mainProgram = "mpfshell";
-    license = licenses.mit;
+    license = lib.licenses.mit;
   };
 }
