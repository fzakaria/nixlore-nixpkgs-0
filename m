From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] phpunit: 12.5.6 -> 12.5.8
Date: Tue, 21 Apr 2026 00:58:33 +0000
Message-ID: <511940.patch.ffd48eed5a8c@nixpkgs.nixlore.dev>
In-Reply-To: <511940@nixpkgs.nixlore.dev>
References: <511940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511940/commits/ffd48eed5a8c8821cbd2621ba6d529919be79bf5
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ce315a5be792d58c6f45df56430668d2a62be73e)
---
 pkgs/by-name/ph/phpunit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ph/phpunit/package.nix b/pkgs/by-name/ph/phpunit/package.nix
index 3b4eadb30057..ab0359f1ca46 100644
--- a/pkgs/by-name/ph/phpunit/package.nix
+++ b/pkgs/by-name/ph/phpunit/package.nix
@@ -10,16 +10,16 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "phpunit";
-  version = "12.5.6";
+  version = "12.5.8";
 
   src = fetchFromGitHub {
     owner = "sebastianbergmann";
     repo = "phpunit";
     tag = finalAttrs.version;
-    hash = "sha256-F2/LMJwLzLz7YuJPq2J6ypgtY9ps5ExiHX6UGvtKh3E=";
+    hash = "sha256-93y2V+QgsjQb1is91kTbxcu1dY8MyM474qIpGRa0pp0=";
   };
 
-  vendorHash = "sha256-8BIl4SBggrp6U3VIrEAq/6MvB5wqnDonzIfJMG41ucQ=";
+  vendorHash = "sha256-2tWUnQuFx1JePE1bvZSg4PunGpe2ecUkcPx07HtouSk=";
 
   passthru = {
     updateScript = nix-update-script { };
