From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.monty: 2026.7.16 -> 2026.10.21
Date: Sun, 25 Oct 2026 16:30:19 +0000
Message-ID: <578879.patch.c74c86760576@nixpkgs.nixlore.dev>
In-Reply-To: <578879@nixpkgs.nixlore.dev>
References: <578879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578879/commits/c74c86760576accbba61f247c0a7ac9f0dfa6f9b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/monty/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/monty/default.nix b/pkgs/development/python-modules/monty/default.nix
index 542e15cbbf1c..00a95a650ffd 100644
--- a/pkgs/development/python-modules/monty/default.nix
+++ b/pkgs/development/python-modules/monty/default.nix
@@ -37,7 +37,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "monty";
-  version = "2026.7.16";
+  version = "2026.10.21";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -45,7 +45,7 @@ buildPythonPackage (finalAttrs: {
     owner = "materialyzeai";
     repo = "monty";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-x5FNw7E3rtrgCWVhMsBpnO+uwu+mB3ELNFdd33+uFds=";
+    hash = "sha256-m8jBiNaD0rn+W0wLmIZ4o79vDwe7vUDxsEMer5PVFWY=";
   };
 
   build-system = [
