From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lxml: 6.0.2 -> 6.1.0
Date: Tue, 01 Dec 2026 15:19:23 +0000
Message-ID: <596144.patch.33411ea364fd@nixpkgs.nixlore.dev>
In-Reply-To: <596144@nixpkgs.nixlore.dev>
References: <596144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596144/commits/33411ea364fdb003c75fab865252a23bd9f36c51
X-GitHub-Login: Noi0103
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/lxml/lxml/blob/lxml-6.1.0/CHANGES.txt

(cherry picked from commit b4b0de8c2515e014a0509241522bb5152525f022)
---
 pkgs/development/python-modules/lxml/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/lxml/default.nix b/pkgs/development/python-modules/lxml/default.nix
index 2892a70dd7c4..d3dd5022478f 100644
--- a/pkgs/development/python-modules/lxml/default.nix
+++ b/pkgs/development/python-modules/lxml/default.nix
@@ -18,21 +18,16 @@
 
 buildPythonPackage rec {
   pname = "lxml";
-  version = "6.0.2";
+  version = "6.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lxml";
     repo = "lxml";
     tag = "lxml-${version}";
-    hash = "sha256-Ri5SzfQJFghRcMAKHS5QKD365OZlio895fSlumq83vs=";
+    hash = "sha256-crFUn1TmxdHXr3ULDKsRy4Y4PR/itaycsWiSDb+pbeg=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail 'Cython>=3.1.4' 'Cython'
-  '';
-
   build-system = [
     cython
     setuptools
