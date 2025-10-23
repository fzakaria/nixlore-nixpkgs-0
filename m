From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gepetto-viewer-corba: 6.0.0 -> 6.1.0
Date: Thu, 23 Oct 2025 14:17:35 +0000
Message-ID: <454919.patch.e5301ef0dec0@nixpkgs.nixlore.dev>
In-Reply-To: <454919@nixpkgs.nixlore.dev>
References: <454919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454919/commits/e5301ef0dec0d5c55f0c2583ad04b7e9ea3e62b3
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gepetto/gepetto-viewer-corba/compare/v6.0.0...v6.1.0
---
 pkgs/by-name/ge/gepetto-viewer-corba/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gepetto-viewer-corba/package.nix b/pkgs/by-name/ge/gepetto-viewer-corba/package.nix
index 89b8d0038123..c941bb97311e 100644
--- a/pkgs/by-name/ge/gepetto-viewer-corba/package.nix
+++ b/pkgs/by-name/ge/gepetto-viewer-corba/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gepetto-viewer-corba";
-  version = "6.0.0";
+  version = "6.1.0";
 
   src = fetchFromGitHub {
     owner = "gepetto";
     repo = "gepetto-viewer-corba";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-+rt6eDlNk3CEC5AsOBJgFEAIqKnM7wxRofyd44H6TUw=";
+    hash = "sha256-T/lpxELvQwSb4gVrzjL934QfdHWeAezbnF4Dp58c/vI=";
   };
 
   outputs = [
