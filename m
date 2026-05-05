From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/93] apksigcopier: remove superflous usage of pname
Date: Tue, 05 May 2026 18:03:55 +0000
Message-ID: <516961.patch.a63b8b2cc5d3@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/a63b8b2cc5d3637e2c791e9b828044ad31e90a61
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apksigcopier/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/apksigcopier/package.nix b/pkgs/by-name/ap/apksigcopier/package.nix
index cd8aafdff6d3..3cd03451a2ed 100644
--- a/pkgs/by-name/ap/apksigcopier/package.nix
+++ b/pkgs/by-name/ap/apksigcopier/package.nix
@@ -46,11 +46,11 @@ python3.pkgs.buildPythonApplication rec {
   '';
 
   postBuild = ''
-    make ${pname}.1
+    make apksigcopier.1
   '';
 
   postInstall = ''
-    installManPage ${pname}.1
+    installManPage apksigcopier.1
   '';
 
   doInstallCheck = true;
