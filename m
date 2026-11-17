From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tractor: 5.2.0 -> 5.1.0
Date: Tue, 17 Nov 2026 16:12:53 +0000
Message-ID: <589570.patch.b5fc91516cb2@nixpkgs.nixlore.dev>
In-Reply-To: <589570@nixpkgs.nixlore.dev>
References: <589570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589570/commits/b5fc91516cb22d1168f45cb5848e945bcd482c9e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tractor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tractor/package.nix b/pkgs/by-name/tr/tractor/package.nix
index b3513b1a2d76..8e9b8e67e2b7 100644
--- a/pkgs/by-name/tr/tractor/package.nix
+++ b/pkgs/by-name/tr/tractor/package.nix
@@ -17,7 +17,7 @@
 
 let
   # This package and pkgs/by-name/ca/carburetor/package.nix should be updated to their latest available versions together.
-  version = "5.2.0";
+  version = "5.1.0";
 in
 python3Packages.buildPythonApplication {
   pname = "tractor";
@@ -30,7 +30,7 @@ python3Packages.buildPythonApplication {
     owner = "tractor";
     repo = "tractor";
     tag = version;
-    hash = "sha256-aO8lRtOE+nrgfwLZhNEriSL/2FZ6UtFCazVBU7evx64=";
+    hash = "sha256-pyGDxHOpaZutUhXRwGAN77fGNn68EWIGgWu80avkuSI=";
   };
 
   nativeBuildInputs = [
