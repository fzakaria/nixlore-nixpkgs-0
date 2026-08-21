From: "Antoine Cotten" <hello@acotten.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] tuigreet: add antoineco as maintainer
Date: Fri, 21 Aug 2026 02:44:37 +0000
Message-ID: <554907.patch.9e84c3bae345@nixpkgs.nixlore.dev>
In-Reply-To: <554907@nixpkgs.nixlore.dev>
References: <554907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554907/commits/9e84c3bae345c075774ecda34bb5d240e06177b8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7b9520ba59cea97e03f2c0158fbfc6db75a29f9a)
---
 pkgs/by-name/tu/tuigreet/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tu/tuigreet/package.nix b/pkgs/by-name/tu/tuigreet/package.nix
index b1a16c8f2f5d..1106b5ea22ea 100644
--- a/pkgs/by-name/tu/tuigreet/package.nix
+++ b/pkgs/by-name/tu/tuigreet/package.nix
@@ -36,7 +36,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/apognu/tuigreet";
     changelog = "https://github.com/apognu/tuigreet/releases/tag/${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      antoineco
+    ];
     platforms = lib.platforms.linux;
     mainProgram = "tuigreet";
   };
