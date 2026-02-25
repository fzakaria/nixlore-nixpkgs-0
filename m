From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] magika: 1.0.1 -> 1.0.2
Date: Wed, 25 Feb 2026 16:45:21 +0000
Message-ID: <494086.patch.85977d06c26b@nixpkgs.nixlore.dev>
In-Reply-To: <494086@nixpkgs.nixlore.dev>
References: <494086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494086/commits/85977d06c26b8afaa6661486e7b38c32162b834f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/magika/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/magika/default.nix b/pkgs/development/python-modules/magika/default.nix
index a1846e289f69..0cf1c3bcc49d 100644
--- a/pkgs/development/python-modules/magika/default.nix
+++ b/pkgs/development/python-modules/magika/default.nix
@@ -26,7 +26,7 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "magika";
-  version = "1.0.1";
+  version = "1.0.2";
   pyproject = true;
 
   # Use pypi tarball instead of GitHub source
@@ -34,7 +34,7 @@ buildPythonPackage (finalAttrs: {
   # while GitHub source requires compiling magika-cli
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-MT+Mv83Jp+VcJChicyMKJzK4mCXlipPeK1dlMTk7g5g=";
+    hash = "sha256-jtkS2PFNBE9D/b0X1r0svdbouCRuib5J9s1UcFNjZnc=";
   };
 
   postPatch = ''
