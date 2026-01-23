From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/22] zotero: Remove unused and confusing check_requirements script
Date: Fri, 23 Jan 2026 15:16:58 +0000
Message-ID: <483099.patch.f39b6cc8bd97@nixpkgs.nixlore.dev>
In-Reply-To: <483099@nixpkgs.nixlore.dev>
References: <483099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483099/commits/f39b6cc8bd979b37ae236f08e29e56c6dfe5315e
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This script is unused and will report some failures, as we patch out the dependency of e.g. git. As such, no one should use it here.

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/zo/zotero/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
index c267d7150e65..76cfaf681bc6 100644
--- a/pkgs/by-name/zo/zotero/package.nix
+++ b/pkgs/by-name/zo/zotero/package.nix
@@ -213,10 +213,6 @@ buildNpmPackage (finalAttrs: {
     done
   '';
 
-  #preBuild = ''
-  #  ./app/scripts/check_requirements
-  #'';
-
   buildPhase = ''
     runHook preBuild
 
