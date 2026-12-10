From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faugus-launcher: 2.6.3 -> 2.6.4
Date: Thu, 10 Dec 2026 15:29:02 +0000
Message-ID: <600376.patch.795ea2e60c19@nixpkgs.nixlore.dev>
In-Reply-To: <600376@nixpkgs.nixlore.dev>
References: <600376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600376/commits/795ea2e60c1985e67b408601da92bd4c1b189804
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Faugus/faugus-launcher/releases/tag/2.6.4
---
 pkgs/by-name/fa/faugus-launcher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/faugus-launcher/package.nix b/pkgs/by-name/fa/faugus-launcher/package.nix
index ec850ffe6538..64da0cda76f0 100644
--- a/pkgs/by-name/fa/faugus-launcher/package.nix
+++ b/pkgs/by-name/fa/faugus-launcher/package.nix
@@ -29,13 +29,13 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "faugus-launcher";
-  version = "2.6.3";
+  version = "2.6.4";
 
   src = fetchFromGitHub {
     owner = "Faugus";
     repo = "faugus-launcher";
     tag = finalAttrs.version;
-    hash = "sha256-HUuEpjq8r+4aZGqc0uHyssJKNldLBJLNr5/p749Tivg=";
+    hash = "sha256-3f62pHgV1rVjQs5fldXgAFg2I46Y1lMtlACh2v/MXEU=";
   };
 
   postPatch = ''
