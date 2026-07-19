From: "lumi" <lumi@suwi.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove lumi
Date: Sun, 19 Jul 2026 20:11:21 +0000
Message-ID: <543612.patch.74f1e0fd88ab@nixpkgs.nixlore.dev>
In-Reply-To: <543612@nixpkgs.nixlore.dev>
References: <543612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543612/commits/74f1e0fd88ab1fdbf858d6ba2107cbf3ca82892b
X-GitHub-Login: lumi-me-not
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     | 6 ------
 pkgs/by-name/sh/shotgun/package.nix | 4 +---
 2 files changed, 1 insertion(+), 9 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 17fef91ebf6f..275e67c6df39 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16684,12 +16684,6 @@
     githubId = 10746692;
     name = "Leopold Luley";
   };
-  lumi = {
-    email = "lumi@pew.im";
-    github = "lumi-me-not";
-    githubId = 26020062;
-    name = "lumi";
-  };
   luminarleaf = {
     github = "LuminarLeaf";
     githubId = 80571430;
diff --git a/pkgs/by-name/sh/shotgun/package.nix b/pkgs/by-name/sh/shotgun/package.nix
index c3126dd8b418..5c3c0f535d80 100644
--- a/pkgs/by-name/sh/shotgun/package.nix
+++ b/pkgs/by-name/sh/shotgun/package.nix
@@ -21,9 +21,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Minimal X screenshot utility";
     homepage = "https://github.com/neXromancers/shotgun";
     license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [
-      lumi
-    ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
     mainProgram = "shotgun";
   };
