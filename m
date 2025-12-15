From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/20] python3Packages.threadpool: update src.extension, src.hash, remove homepage
Date: Mon, 15 Dec 2025 23:15:39 +0000
Message-ID: <471180.patch.1c22cb1ea4c4@nixpkgs.nixlore.dev>
In-Reply-To: <471180@nixpkgs.nixlore.dev>
References: <471180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471180/commits/1c22cb1ea4c4eea9b5f3802a6641c109ec57df14
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/threadpool/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/threadpool/default.nix b/pkgs/development/python-modules/threadpool/default.nix
index e14ee1d3ba3b..b6c071c72f82 100644
--- a/pkgs/development/python-modules/threadpool/default.nix
+++ b/pkgs/development/python-modules/threadpool/default.nix
@@ -10,12 +10,14 @@ buildPythonPackage rec {
   format = "setuptools";
 
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "197gzrxn9lbk0q1v079814c6s05cr4rwzyl6c1m6inkyif4yzr6c";
+    inherit version;
+    pname = "threadpool";
+    extension = "zip";
+    hash = "sha256-aju7DA584m/08kGTwVRkWVdUvUb4fYQSanwnc923uco=";
   };
 
   meta = {
-    homepage = "https://chrisarndt.de/projects/threadpool/";
+    # homepage was "https://chrisarndt.de/projects/threadpool/" but this is now a 404
     description = "Easy to use object-oriented thread pool framework";
     license = lib.licenses.mit;
   };
