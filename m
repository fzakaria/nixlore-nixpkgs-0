From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/84] pdfsam-basic: update mvnHash after maven package update
Date: Mon, 19 Oct 2026 11:50:25 +0000
Message-ID: <575970.patch.bfbcaf34858d@nixpkgs.nixlore.dev>
In-Reply-To: <575970@nixpkgs.nixlore.dev>
References: <575970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575970/commits/bfbcaf34858d6e6bde87c10c30c132c667513932
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdfsam-basic/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pd/pdfsam-basic/package.nix b/pkgs/by-name/pd/pdfsam-basic/package.nix
index 8b6dbeab2cab..8c8b367bf593 100644
--- a/pkgs/by-name/pd/pdfsam-basic/package.nix
+++ b/pkgs/by-name/pd/pdfsam-basic/package.nix
@@ -122,7 +122,7 @@ maven.buildMavenPackage rec {
   };
 
   mvnParameters = "-Drelease -Dmaven.test.skip";
-  mvnHash = "sha256-l8ns++RTK69AV2dq8EFPOzhfzhcgYQlF/OUZ0IZ7QII=";
+  mvnHash = "sha256-W0RDSDcUYG2Pd11rf68o7X1BjMWk4SMwH1fFwWqd1Lg=";
 
   # The mac profile declares exec-maven-plugin twice (jpackage and
   # notarize-dmg executions). Maven >= 3.10 rejects duplicate plugins as a
