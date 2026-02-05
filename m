From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bolt-launcher: update meta.homepage
Date: Thu, 05 Feb 2026 00:01:41 +0000
Message-ID: <487080.patch.c3636eae10e3@nixpkgs.nixlore.dev>
In-Reply-To: <487080@nixpkgs.nixlore.dev>
References: <487080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487080/commits/c3636eae10e3aa8b6a65fb6eb50d5686774874f0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4745182259063eea8db0447a2670b1db35401b61)
---
 pkgs/by-name/bo/bolt-launcher/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix
index 6b3b86be9629..71ee0cc655eb 100644
--- a/pkgs/by-name/bo/bolt-launcher/package.nix
+++ b/pkgs/by-name/bo/bolt-launcher/package.nix
@@ -147,7 +147,7 @@ buildFHSEnv {
   runScript = "${bolt.name}";
 
   meta = {
-    homepage = "https://github.com/Adamcake/Bolt";
+    homepage = "https://codeberg.org/Adamcake/Bolt";
     description = "Alternative launcher for RuneScape";
     longDescription = ''
       Bolt Launcher supports HDOS/RuneLite by default with an optional feature flag for RS3 (enableRS3).
