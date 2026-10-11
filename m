From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] komikku: 51.0.0 -> 51.1.0
Date: Sun, 11 Oct 2026 12:50:10 +0000
Message-ID: <572800.patch.d5d276533402@nixpkgs.nixlore.dev>
In-Reply-To: <572800@nixpkgs.nixlore.dev>
References: <572800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572800/commits/d5d2765334029094304035a991fb1b3f6b4ae48c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f41edf69520abdcc174e929aaf830df7a63aaf56)
---
 pkgs/by-name/ko/komikku/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ko/komikku/package.nix b/pkgs/by-name/ko/komikku/package.nix
index 861f893a26b8..7bcca0990aea 100644
--- a/pkgs/by-name/ko/komikku/package.nix
+++ b/pkgs/by-name/ko/komikku/package.nix
@@ -25,14 +25,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "komikku";
-  version = "51.0.0";
+  version = "51.1.0";
   pyproject = false;
 
   src = fetchFromCodeberg {
     owner = "valos";
     repo = "Komikku";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5YEvYdkktoIEWoyTLop4tNVxG69/qPneOO0i0nW/Tfg=";
+    hash = "sha256-I5qu1P6X4A8w3EfdlTPlSqvon+uqNfUx4KICWXoMaQk=";
   };
 
   nativeBuildInputs = [
