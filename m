From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.genshi: 0.7.11 -> 0.7.12
Date: Fri, 30 Oct 2026 22:31:40 +0000
Message-ID: <581163.patch.24091540d490@nixpkgs.nixlore.dev>
In-Reply-To: <581163@nixpkgs.nixlore.dev>
References: <581163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581163/commits/24091540d4901138b532f7a5aa8e1c1f880f7203
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/genshi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/genshi/default.nix b/pkgs/development/python-modules/genshi/default.nix
index d09b9833ffda..b85fbb6a6425 100644
--- a/pkgs/development/python-modules/genshi/default.nix
+++ b/pkgs/development/python-modules/genshi/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "genshi";
-  version = "0.7.11";
+  version = "0.7.12";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-gsT5u/SwO+UWKiTW2OT9v+PtJgLT68v1BaMzUKN53Lc=";
+    hash = "sha256-S8ohpaJRXav5hRdr6Jels7YkYmtKn8tkhyC3xfq3Fic=";
   };
 
   build-system = [ setuptools_80 ];
