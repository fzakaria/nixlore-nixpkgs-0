From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymeshlab: 2025.7 -> 2025.7.post1
Date: Sat, 31 Jan 2026 15:02:37 +0000
Message-ID: <485647.patch.1817f9cc18c5@nixpkgs.nixlore.dev>
In-Reply-To: <485647@nixpkgs.nixlore.dev>
References: <485647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485647/commits/1817f9cc18c57ca03c31d9b14786b5a20a8e4906
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymeshlab/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymeshlab/default.nix b/pkgs/development/python-modules/pymeshlab/default.nix
index a95ebb42bf3e..67700965764b 100644
--- a/pkgs/development/python-modules/pymeshlab/default.nix
+++ b/pkgs/development/python-modules/pymeshlab/default.nix
@@ -23,7 +23,7 @@
 }:
 
 let
-  version = "2025.7";
+  version = "2025.7.post1";
 in
 buildPythonPackage {
   inherit version;
@@ -34,7 +34,7 @@ buildPythonPackage {
     owner = "cnr-isti-vclab";
     repo = "pymeshlab";
     tag = "v${version}";
-    hash = "sha256-LCR2/AyX9uVX4xhZareUL6YlpUsCFiGDMBB5nFp+H6k=";
+    hash = "sha256-TfnPdnq1rBx+spRw966jwyKxgXSlISLmacXQbvKU+OI=";
   };
 
   patches = [
