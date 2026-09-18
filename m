From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/21] python3Packages.pymeshlab: remove explicit strictDeps
Date: Fri, 18 Sep 2026 14:02:59 +0000
Message-ID: <564599.patch.8b2189bd2588@nixpkgs.nixlore.dev>
In-Reply-To: <564599@nixpkgs.nixlore.dev>
References: <564599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564599/commits/8b2189bd2588c46badb422ba8fc29c0099eaac0f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymeshlab/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/pymeshlab/default.nix b/pkgs/development/python-modules/pymeshlab/default.nix
index e5810e70687e..6904359d3963 100644
--- a/pkgs/development/python-modules/pymeshlab/default.nix
+++ b/pkgs/development/python-modules/pymeshlab/default.nix
@@ -98,7 +98,6 @@ buildPythonPackage {
 
   pythonImportsCheck = [ "pymeshlab" ];
 
-  strictDeps = true;
   __structuredAttrs = true;
 
   meta = {
