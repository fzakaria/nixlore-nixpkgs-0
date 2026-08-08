From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonDocs.html.python314: 3.14.6 -> 3.14.7
Date: Sat, 08 Aug 2026 15:18:26 +0000
Message-ID: <550514.patch.a8e87d90d5a8@nixpkgs.nixlore.dev>
In-Reply-To: <550514@nixpkgs.nixlore.dev>
References: <550514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550514/commits/a8e87d90d5a82d80a2929a1e9252bcfb18908e81
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/cpython/docs/3.14-html.nix          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/python/cpython/docs/3.14-html.nix b/pkgs/development/interpreters/python/cpython/docs/3.14-html.nix
index 44c81cf7dfa3..3791213f40a1 100644
--- a/pkgs/development/interpreters/python/cpython/docs/3.14-html.nix
+++ b/pkgs/development/interpreters/python/cpython/docs/3.14-html.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation {
   pname = "python314-docs-html";
-  version = "3.14.6";
+  version = "3.14.7";
 
   src = fetchurl {
-    url = "https://www.python.org/ftp/python/doc/3.14.6/python-3.14.6-docs-html.tar.bz2";
-    sha256 = "0hm49y5di6zxka8425q6ksw2psfzcn9mmgjq2k5x86w3x47k0jrh";
+    url = "https://www.python.org/ftp/python/doc/3.14.7/python-3.14.7-docs-html.tar.bz2";
+    sha256 = "sha256-1IS3hOw1xXdsX/VfgfqYS1JRo4tTKyS7AOQxSL1z/+k=";
   };
   installPhase = ''
     mkdir -p $out/share/doc/python314
