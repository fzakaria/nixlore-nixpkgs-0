From: "Conor" <conorboyle07@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lollypop: 1.4.40 -> 1.4.48
Date: Sun, 08 Nov 2026 01:46:42 +0000
Message-ID: <584787.patch.8634294003a7@nixpkgs.nixlore.dev>
In-Reply-To: <584787@nixpkgs.nixlore.dev>
References: <584787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584787/commits/8634294003a7b7dcb71d4977b5a4fa93a044120d
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lollypop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lo/lollypop/package.nix b/pkgs/by-name/lo/lollypop/package.nix
index 90a984c4394a..f70c72de3218 100644
--- a/pkgs/by-name/lo/lollypop/package.nix
+++ b/pkgs/by-name/lo/lollypop/package.nix
@@ -28,7 +28,7 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "lollypop";
-  version = "1.4.40";
+  version = "1.4.48";
 
   pyproject = false;
 
@@ -38,7 +38,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     repo = "lollypop";
     rev = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-hdReviNgcigXuNqJns6aPW+kixlpmRXtqrLlm/LGHBo=";
+    hash = "sha256-rfZtP7KQRLLph76YDYV/64HhR0w4nB8Yf5wqGwL2swQ=";
   };
 
   nativeBuildInputs = [
