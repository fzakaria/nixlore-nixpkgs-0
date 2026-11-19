From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] classicube: 1.3.9 -> 1.4.0
Date: Thu, 19 Nov 2026 02:16:11 +0000
Message-ID: <590199.patch.a5d1ce5d18da@nixpkgs.nixlore.dev>
In-Reply-To: <590199@nixpkgs.nixlore.dev>
References: <590199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590199/commits/a5d1ce5d18da1983302c5e0c2760fd115c4b5670
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/classicube/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/classicube/package.nix b/pkgs/by-name/cl/classicube/package.nix
index 171a03bfa04d..a25bef643485 100644
--- a/pkgs/by-name/cl/classicube/package.nix
+++ b/pkgs/by-name/cl/classicube/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ClassiCube";
-  version = "1.3.9";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "ClassiCube";
     repo = "ClassiCube";
     tag = finalAttrs.version;
-    hash = "sha256-UIqYo2nyrt89fv0/aBRLtowrvXMt1H7F66sF/Xf4iNY=";
+    hash = "sha256-C/MkYARtMNQSmiEZBxBFE1goCRzboy/hGNjL2QIhxBY=";
   };
 
   nativeBuildInputs = [
