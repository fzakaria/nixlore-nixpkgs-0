From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonDocs.html.python315: 3.15.2 -> 3.15.3
Date: Wed, 09 Dec 2026 13:35:56 +0000
Message-ID: <599831.patch.9a92085d8f9e@nixpkgs.nixlore.dev>
In-Reply-To: <599831@nixpkgs.nixlore.dev>
References: <599831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599831/commits/9a92085d8f9eaa8e1783d5ed92de2fbbda1aab29
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/cpython/docs/3.15-html.nix          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/python/cpython/docs/3.15-html.nix b/pkgs/development/interpreters/python/cpython/docs/3.15-html.nix
index 4ef332ceec41..ac16ce92ce6c 100644
--- a/pkgs/development/interpreters/python/cpython/docs/3.15-html.nix
+++ b/pkgs/development/interpreters/python/cpython/docs/3.15-html.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation {
   pname = "python315-docs-html";
-  version = "3.15.2";
+  version = "3.15.3";
 
   src = fetchurl {
-    url = "https://www.python.org/ftp/python/doc/3.15.2/python-3.15.2-docs-html.tar.bz2";
-    sha256 = "sha256-zSEVuVmb6GwvYeWHR9aS4jdr2b1DTrhuIzrqaWjcPz4=";
+    url = "https://www.python.org/ftp/python/doc/3.15.3/python-3.15.3-docs-html.tar.bz2";
+    sha256 = "sha256-IO2/71esU3eUrLldwGKJ2PNljcpVgZ8M7l15FRRIkhw=";
   };
   installPhase = ''
     mkdir -p $out/share/doc/python315
