From: "Skye" <skyekaplynvasquez@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix typo in package description
Date: Thu, 04 Jun 2026 13:00:27 +0000
Message-ID: <527965.patch.c045e8df0966@nixpkgs.nixlore.dev>
In-Reply-To: <527965@nixpkgs.nixlore.dev>
References: <527965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527965/commits/c045e8df0966641e43412da42058aa4e8f758c8f
X-GitHub-Login: 9128hotel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/jugglinglab/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ju/jugglinglab/package.nix b/pkgs/by-name/ju/jugglinglab/package.nix
index 623131b2279e..b27ef7717856 100644
--- a/pkgs/by-name/ju/jugglinglab/package.nix
+++ b/pkgs/by-name/ju/jugglinglab/package.nix
@@ -81,7 +81,7 @@ maven.buildMavenPackage rec {
   '';
 
   meta = {
-    description = "Program to visualize different juggling pattens";
+    description = "Program to visualize different juggling patterns";
     homepage = "https://jugglinglab.org/";
     license = lib.licenses.gpl2Only;
     mainProgram = "jugglinglab";
