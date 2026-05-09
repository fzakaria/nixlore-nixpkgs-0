From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pgformatter: 5.9 -> 5.10
Date: Sat, 09 May 2026 20:23:21 +0000
Message-ID: <518491.patch.4b835e1ec3c1@nixpkgs.nixlore.dev>
In-Reply-To: <518491@nixpkgs.nixlore.dev>
References: <518491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518491/commits/4b835e1ec3c1b2f5f665dbfd1262a247141e57cb
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/darold/pgFormatter/releases/tag/v5.10
Diff: https://github.com/darold/pgFormatter/compare/v5.9...v5.10
---
 pkgs/by-name/pg/pgformatter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pg/pgformatter/package.nix b/pkgs/by-name/pg/pgformatter/package.nix
index e8f2e449bcfe..ffce37761ff8 100644
--- a/pkgs/by-name/pg/pgformatter/package.nix
+++ b/pkgs/by-name/pg/pgformatter/package.nix
@@ -8,13 +8,13 @@
 
 perlPackages.buildPerlPackage rec {
   pname = "pgformatter";
-  version = "5.9";
+  version = "5.10";
 
   src = fetchFromGitHub {
     owner = "darold";
     repo = "pgFormatter";
     tag = "v${version}";
-    hash = "sha256-G4Bbg8tNlwV8VCVKCamhlQ/pGf8hWCkABm6f8i5doos=";
+    hash = "sha256-OWw47okAs8x4Ri8+IJHPhy6YSkSN2sBlJ0v8h6GlhfU=";
   };
 
   outputs = [ "out" ];
