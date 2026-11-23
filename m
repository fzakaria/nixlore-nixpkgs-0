From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lxst: 0.6.0 -> 0.6.1
Date: Mon, 23 Nov 2026 05:44:20 +0000
Message-ID: <591977.patch.b8a8e35a1744@nixpkgs.nixlore.dev>
In-Reply-To: <591977@nixpkgs.nixlore.dev>
References: <591977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591977/commits/b8a8e35a17443621e130a04c3285d96a72099322
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lxst/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lxst/default.nix b/pkgs/development/python-modules/lxst/default.nix
index b0875435b478..847fea6d2509 100644
--- a/pkgs/development/python-modules/lxst/default.nix
+++ b/pkgs/development/python-modules/lxst/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lxst";
-  version = "0.6.0";
+  version = "0.6.1";
   format = "wheel";
 
   src = fetchPypi {
@@ -23,7 +23,7 @@ buildPythonPackage (finalAttrs: {
     format = "wheel";
     dist = "py3";
     python = "py3";
-    hash = "sha256-xFi010YXSbAE3gKCGVO31ngqZcHEgelaNiGXaM0uoAQ=";
+    hash = "sha256-gkq/uVqO04rfnrgc8Z+LMg7Og3aZLMFSj7Mecsh5iZg=";
   };
 
   # We can't use a postPatch here to do the substitution because the wheel is
