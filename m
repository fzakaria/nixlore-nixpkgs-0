From: "Coca" <me@coca.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.soundcloud-v2: 1.6.2 -> 1.7.0
Date: Sun, 26 Apr 2026 10:51:25 +0000
Message-ID: <513666.patch.8297341934e9@nixpkgs.nixlore.dev>
In-Reply-To: <513666@nixpkgs.nixlore.dev>
References: <513666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513666/commits/8297341934e9bc68afac1a09cf4dbb18fbfa0adf
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/soundcloud-v2/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/soundcloud-v2/default.nix b/pkgs/development/python-modules/soundcloud-v2/default.nix
index 4e1409053443..9f0b7fdf3076 100644
--- a/pkgs/development/python-modules/soundcloud-v2/default.nix
+++ b/pkgs/development/python-modules/soundcloud-v2/default.nix
@@ -4,20 +4,20 @@
   fetchFromGitHub,
   dacite,
   python-dateutil,
-  requests,
+  curl-cffi,
   setuptools,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "soundcloud-v2";
-  version = "1.6.2";
+  version = "1.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "7x11x13";
     repo = "soundcloud.py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-V+eEBMlzHbNM3dd+vBNkIvjwc+DdV8RZTasSggCv/jY=";
+    hash = "sha256-5Mb7Dt5TYAI/xTMezSWE9klP4Psw59gTEy1448O7CIw=";
   };
 
   build-system = [ setuptools ];
@@ -25,7 +25,7 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     dacite
     python-dateutil
-    requests
+    curl-cffi
   ];
 
   # tests require network
