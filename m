From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jupyter-server: 2.21.0 -> 2.21.1
Date: Sat, 24 Oct 2026 09:49:20 +0000
Message-ID: <578233.patch.852eb1a396fd@nixpkgs.nixlore.dev>
In-Reply-To: <578233@nixpkgs.nixlore.dev>
References: <578233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578233/commits/852eb1a396fdea12482ac3f1070d0f727819495d
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jupyter-server/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jupyter-server/default.nix b/pkgs/development/python-modules/jupyter-server/default.nix
index 89a176de3e4a..090bbd68ac60 100644
--- a/pkgs/development/python-modules/jupyter-server/default.nix
+++ b/pkgs/development/python-modules/jupyter-server/default.nix
@@ -43,7 +43,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "jupyter-server";
-  version = "2.21.0";
+  version = "2.21.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -51,7 +51,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "jupyter_server";
     inherit (finalAttrs) version;
-    hash = "sha256-cNmhiD9X01duoX9M4GHsGnqtfvOI0AQoz7f15PACInE=";
+    hash = "sha256-qJYKopJj9gQSg+l9R1awmftJt2e6q2NxiR7LG9QKY98=";
   };
 
   build-system = [
