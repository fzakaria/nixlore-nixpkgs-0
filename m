From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lxst: 0.5.4 -> 0.6.0
Date: Mon, 09 Nov 2026 21:52:40 +0000
Message-ID: <585719.patch.e8ccb899e57e@nixpkgs.nixlore.dev>
In-Reply-To: <585719@nixpkgs.nixlore.dev>
References: <585719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585719/commits/e8ccb899e57eb3ae3aee9a5b19acfa8c95cc0d99
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lxst/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lxst/default.nix b/pkgs/development/python-modules/lxst/default.nix
index 163ef8773bbe..b0875435b478 100644
--- a/pkgs/development/python-modules/lxst/default.nix
+++ b/pkgs/development/python-modules/lxst/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lxst";
-  version = "0.5.4";
+  version = "0.6.0";
   format = "wheel";
 
   src = fetchPypi {
@@ -23,7 +23,7 @@ buildPythonPackage (finalAttrs: {
     format = "wheel";
     dist = "py3";
     python = "py3";
-    hash = "sha256-/q3rJE0SN4wnw12+SKJR/02wP688j1W3afnXZW0K3rc=";
+    hash = "sha256-xFi010YXSbAE3gKCGVO31ngqZcHEgelaNiGXaM0uoAQ=";
   };
 
   # We can't use a postPatch here to do the substitution because the wheel is
