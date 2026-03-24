From: "Sav Tripodi" <sav@sanico.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] git-lfs: add maintainer savtrip
Date: Tue, 24 Mar 2026 11:18:03 +0000
Message-ID: <503005.patch.c062e7880c21@nixpkgs.nixlore.dev>
In-Reply-To: <503005@nixpkgs.nixlore.dev>
References: <503005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503005/commits/c062e7880c2190df4be16b96368743bb88e52953
X-GitHub-Login: savtrip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-lfs/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-lfs/package.nix b/pkgs/by-name/gi/git-lfs/package.nix
index 67aa8173cd55..345aa81d8370 100644
--- a/pkgs/by-name/gi/git-lfs/package.nix
+++ b/pkgs/by-name/gi/git-lfs/package.nix
@@ -107,7 +107,10 @@ buildGoModule (finalAttrs: {
     homepage = "https://git-lfs.github.com/";
     changelog = "https://github.com/git-lfs/git-lfs/raw/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ twey ];
+    maintainers = with lib.maintainers; [
+      twey
+      savtrip
+    ];
     mainProgram = "git-lfs";
   };
 })
