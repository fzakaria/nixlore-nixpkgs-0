From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bolt-launcher: update meta.changelog
Date: Thu, 05 Feb 2026 00:01:42 +0000
Message-ID: <487080.patch.9140e0e832ce@nixpkgs.nixlore.dev>
In-Reply-To: <487080@nixpkgs.nixlore.dev>
References: <487080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487080/commits/9140e0e832ced9a7dc51c6daacfe4aa29d2afa26
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b35efa241763cf82e5bcd767675c28525c3f1b17)
---
 pkgs/by-name/bo/bolt-launcher/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix
index 71ee0cc655eb..3f6122c0db9d 100644
--- a/pkgs/by-name/bo/bolt-launcher/package.nix
+++ b/pkgs/by-name/bo/bolt-launcher/package.nix
@@ -148,6 +148,7 @@ buildFHSEnv {
 
   meta = {
     homepage = "https://codeberg.org/Adamcake/Bolt";
+    changelog = "https://codeberg.org/Adamcake/Bolt/releases/tag/${bolt.version}";
     description = "Alternative launcher for RuneScape";
     longDescription = ''
       Bolt Launcher supports HDOS/RuneLite by default with an optional feature flag for RS3 (enableRS3).
