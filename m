From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wyoming-piper: 2.5.2 -> 2.5.4
Date: Sat, 21 Nov 2026 00:03:29 +0000
Message-ID: <591083.patch.fd19df022b48@nixpkgs.nixlore.dev>
In-Reply-To: <591083@nixpkgs.nixlore.dev>
References: <591083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591083/commits/fd19df022b485e431bb1dbf39e248278f1e01b55
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/OHF-Voice/wyoming-piper/blob/refs/tags/v2.5.4/CHANGELOG.md
---
 pkgs/by-name/wy/wyoming-piper/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wy/wyoming-piper/package.nix b/pkgs/by-name/wy/wyoming-piper/package.nix
index 3a5e668cde4c..ec8849dc1fec 100644
--- a/pkgs/by-name/wy/wyoming-piper/package.nix
+++ b/pkgs/by-name/wy/wyoming-piper/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "wyoming-piper";
-  version = "2.5.2";
+  version = "2.5.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "OHF-Voice";
     repo = "wyoming-piper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gz/Pxf4GUZLCBsRW6ML/6l+rdcb17V4rZ7ltvjcN694=";
+    hash = "sha256-6IQdcB8d2arKZx4Un9+arOU/cVYmRpNHEXRGFB7rQtA=";
   };
 
   build-system = with python3Packages; [
