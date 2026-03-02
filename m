From: "puzzlewolf" <nixos@nora.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] html2pdf4doc: add missing dependency
Date: Mon, 02 Mar 2026 10:33:56 +0000
Message-ID: <495782.patch.685f770a18ec@nixpkgs.nixlore.dev>
In-Reply-To: <495782@nixpkgs.nixlore.dev>
References: <495782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495782/commits/685f770a18ec793fd7cad3d76bbb856fe74f8a9a
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/html2pdf4doc/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/html2pdf4doc/default.nix b/pkgs/development/python-modules/html2pdf4doc/default.nix
index 8d86e7246fe6..216d5ed88243 100644
--- a/pkgs/development/python-modules/html2pdf4doc/default.nix
+++ b/pkgs/development/python-modules/html2pdf4doc/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   hatchling,
+  pypdf,
   requests,
   selenium,
   versionCheckHook,
@@ -26,6 +27,7 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
+    pypdf
     requests
     selenium
     webdriver-manager
