From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jugglinglab: fix typo in description
Date: Fri, 05 Jun 2026 20:57:44 +0000
Message-ID: <528576.patch.3f2f77e00f3f@nixpkgs.nixlore.dev>
In-Reply-To: <528576@nixpkgs.nixlore.dev>
References: <528576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528576/commits/3f2f77e00f3f1bc7b3fa6e9d2d90cd72fd5cbd43
X-GitHub-Login: TomaSajt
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
