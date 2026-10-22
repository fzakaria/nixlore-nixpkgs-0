From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonDocs.html.python315: 3.15.0 -> 3.15.1
Date: Thu, 22 Oct 2026 01:45:17 +0000
Message-ID: <577151.patch.b4a1bcd900db@nixpkgs.nixlore.dev>
In-Reply-To: <577151@nixpkgs.nixlore.dev>
References: <577151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577151/commits/b4a1bcd900db51111795701881d8c8bf4e3a6b3c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/cpython/docs/3.15-html.nix          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/python/cpython/docs/3.15-html.nix b/pkgs/development/interpreters/python/cpython/docs/3.15-html.nix
index f05fa8a4ad06..31f855257cac 100644
--- a/pkgs/development/interpreters/python/cpython/docs/3.15-html.nix
+++ b/pkgs/development/interpreters/python/cpython/docs/3.15-html.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation {
   pname = "python315-docs-html";
-  version = "3.15.0";
+  version = "3.15.1";
 
   src = fetchurl {
-    url = "https://www.python.org/ftp/python/doc/3.15.0/python-3.15.0-docs-html.tar.bz2";
-    sha256 = "sha256-jJE8LrZaFEQCw/aS3h/LDMeebauP+W9ASIBIbHUnfIQ=";
+    url = "https://www.python.org/ftp/python/doc/3.15.1/python-3.15.1-docs-html.tar.bz2";
+    sha256 = "sha256-ni1iRohFopk0ocM5JP0XQgs730I38ipn5URq7Rd1Ga4=";
   };
   installPhase = ''
     mkdir -p $out/share/doc/python315
