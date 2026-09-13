From: "yvnth" <yashupress@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] scenefx: add yvnth as maintainer
Date: Sun, 13 Sep 2026 13:45:26 +0000
Message-ID: <562893.patch.e8f558638f01@nixpkgs.nixlore.dev>
In-Reply-To: <562893@nixpkgs.nixlore.dev>
References: <562893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562893/commits/e8f558638f01202b8f5ac94582e84f1beabaafab
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scenefx/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/scenefx/package.nix b/pkgs/by-name/sc/scenefx/package.nix
index 646e0e1156f6..e323bf1eb90c 100644
--- a/pkgs/by-name/sc/scenefx/package.nix
+++ b/pkgs/by-name/sc/scenefx/package.nix
@@ -68,7 +68,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = finalAttrs.src.meta.homepage;
     license = lib.licenses.mit;
     mainProgram = "scenefx";
-    maintainers = with lib.maintainers; [ swarsel ];
+    maintainers = with lib.maintainers; [
+      swarsel
+      yvnth
+    ];
     pkgConfigModules = [ "scenefx-${lib.versions.majorMinor finalAttrs.version}" ];
     platforms = lib.platforms.all;
   };
