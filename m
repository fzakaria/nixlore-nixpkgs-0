From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyenv: 2.6.24 -> 2.6.26
Date: Wed, 11 Mar 2026 11:21:00 +0000
Message-ID: <498809.patch.2621fc8cb17f@nixpkgs.nixlore.dev>
In-Reply-To: <498809@nixpkgs.nixlore.dev>
References: <498809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498809/commits/2621fc8cb17f1ed3d05c09ef3672d9709d886265
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyenv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/py/pyenv/package.nix b/pkgs/by-name/py/pyenv/package.nix
index 5bb34fa993c7..25272397503e 100644
--- a/pkgs/by-name/py/pyenv/package.nix
+++ b/pkgs/by-name/py/pyenv/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pyenv";
-  version = "2.6.24";
+  version = "2.6.26";
 
   src = fetchFromGitHub {
     owner = "pyenv";
     repo = "pyenv";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-s8roBirIoZQ1IJ76Tu5HM/EXiAug2O7wMOAFamqBFqw=";
+    hash = "sha256-E5d2euRgPGBqsN3L34T+5gZSePZ8cm36VHvLD7nyyWE=";
   };
 
   nativeBuildInputs = [
