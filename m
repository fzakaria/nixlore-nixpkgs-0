From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-benedict: 0.40.1 -> 0.41.0
Date: Sun, 06 Dec 2026 01:29:40 +0000
Message-ID: <598163.patch.81096b28c313@nixpkgs.nixlore.dev>
In-Reply-To: <598163@nixpkgs.nixlore.dev>
References: <598163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598163/commits/81096b28c3134f6fc973a7ecd48cca26f8f8ddd9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-benedict/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-benedict/default.nix b/pkgs/development/python-modules/python-benedict/default.nix
index 4f4c9c35395d..a40e5e1ab1df 100644
--- a/pkgs/development/python-modules/python-benedict/default.nix
+++ b/pkgs/development/python-modules/python-benedict/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-benedict";
-  version = "0.40.1";
+  version = "0.41.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fabiocaccamo";
     repo = "python-benedict";
     tag = finalAttrs.version;
-    hash = "sha256-Nv9QPIPr3yxHQoSGcAzD9j/LfTOFhZoKpVveirDkxss=";
+    hash = "sha256-Wr3ZBFczGmv2G61OKIk9IMFsvNNGNCGhbCMcmqUOVN8=";
   };
 
   pythonRelaxDeps = [
