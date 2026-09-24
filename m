From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wyoming-piper: 2.4.3 -> 2.5.2
Date: Thu, 24 Sep 2026 15:46:50 +0000
Message-ID: <566553.patch.4c915538b5cc@nixpkgs.nixlore.dev>
In-Reply-To: <566553@nixpkgs.nixlore.dev>
References: <566553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566553/commits/4c915538b5cc0f130b878e09fe2994e7333f95b9
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/OHF-Voice/wyoming-piper/blob/refs/tags/v2.5.2/CHANGELOG.md
---
 pkgs/by-name/wy/wyoming-piper/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wy/wyoming-piper/package.nix b/pkgs/by-name/wy/wyoming-piper/package.nix
index e1773b3d9890..3a5e668cde4c 100644
--- a/pkgs/by-name/wy/wyoming-piper/package.nix
+++ b/pkgs/by-name/wy/wyoming-piper/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "wyoming-piper";
-  version = "2.4.3";
+  version = "2.5.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "OHF-Voice";
     repo = "wyoming-piper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TjrH+v/s/strNSQl6LIweITDuMdL4bNIH3Jm6vz+jH4=";
+    hash = "sha256-gz/Pxf4GUZLCBsRW6ML/6l+rdcb17V4rZ7ltvjcN694=";
   };
 
   build-system = with python3Packages; [
@@ -39,6 +39,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   optional-dependencies = with python3Packages; {
     http = wyoming.optional-dependencies.http;
+    ja = piper-tts.optional-dependencies.ja;
     # We do not follow the dependency dance upstream does as that would require overrideAttrs.
     # omnivoice = [ omnivoice ]; # not packaged, yet
     web = [ flask ];
