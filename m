From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/84] apgdiff: update mvnHash after maven package update
Date: Mon, 19 Oct 2026 11:49:34 +0000
Message-ID: <575970.patch.a294977cacf6@nixpkgs.nixlore.dev>
In-Reply-To: <575970@nixpkgs.nixlore.dev>
References: <575970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575970/commits/a294977cacf6fc8e10edaeaca5bdaf58213e8181
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apgdiff/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ap/apgdiff/package.nix b/pkgs/by-name/ap/apgdiff/package.nix
index 17bd4b786974..897f00514831 100644
--- a/pkgs/by-name/ap/apgdiff/package.nix
+++ b/pkgs/by-name/ap/apgdiff/package.nix
@@ -23,7 +23,7 @@ maven.buildMavenPackage rec {
       src/main/resources/cz/startnet/utils/pgdiff/Resources.properties
   '';
 
-  mvnHash = "sha256-zJQirS8sVqHKZsBukEOf7ox5IeiAVOP6wEHWb4CAyxc=";
+  mvnHash = "sha256-xfXD/YnK3v++YJA6EJC/F7xz6G4J65gyB1Kf50Jsug4=";
 
   nativeBuildInputs = [ makeWrapper ];
 
