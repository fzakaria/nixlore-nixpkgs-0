From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioaquarite: 0.13.1 -> 0.14.0b1
Date: Sun, 22 Nov 2026 09:15:54 +0000
Message-ID: <591657.patch.5b32da98cbf6@nixpkgs.nixlore.dev>
In-Reply-To: <591657@nixpkgs.nixlore.dev>
References: <591657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591657/commits/5b32da98cbf6e578716abd5ac05c39d0d59a9899
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioaquarite/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioaquarite/default.nix b/pkgs/development/python-modules/aioaquarite/default.nix
index c64a43b69dab..204620d12e46 100644
--- a/pkgs/development/python-modules/aioaquarite/default.nix
+++ b/pkgs/development/python-modules/aioaquarite/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioaquarite";
-  version = "0.13.1";
+  version = "0.14.0b1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fdebrus";
     repo = "aioaquarite";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CxbBErzTN3+CnCgHRgoc9SufhyUg+bUPJA9o4e+e2+A=";
+    hash = "sha256-gJ5GufLHqDRYhHxrxaudIkwapeWWqW+D7G3IPvQig30=";
   };
 
   build-system = [ setuptools ];
