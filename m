From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maigret: allow later pypdf releases
Date: Fri, 01 May 2026 08:09:41 +0000
Message-ID: <515338.patch.0cfb22c02a5f@nixpkgs.nixlore.dev>
In-Reply-To: <515338@nixpkgs.nixlore.dev>
References: <515338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515338/commits/0cfb22c02a5f8d7e5a0753459af187aa1fd949f4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maigret/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/maigret/package.nix b/pkgs/by-name/ma/maigret/package.nix
index 06969bb1581b..282880e139f4 100644
--- a/pkgs/by-name/ma/maigret/package.nix
+++ b/pkgs/by-name/ma/maigret/package.nix
@@ -22,6 +22,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   pythonRemoveDeps = [
     "future-annotations"
     "future"
+    "PyPDF2"
     "six"
   ];
 
@@ -55,7 +56,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
       networkx
       platformdirs
       pycountry
-      pypdf2
+      pypdf
       pysocks
       python-bidi
       pyvis
