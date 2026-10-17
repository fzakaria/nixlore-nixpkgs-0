From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openrgb-plugin-effects: 1.0 -> 1.1
Date: Sat, 17 Oct 2026 13:04:25 +0000
Message-ID: <575248.patch.f5af9326f31c@nixpkgs.nixlore.dev>
In-Reply-To: <575248@nixpkgs.nixlore.dev>
References: <575248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575248/commits/f5af9326f31ca7322c192abce43014bc816dea0c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openrgb-plugin-effects/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openrgb-plugin-effects/package.nix b/pkgs/by-name/op/openrgb-plugin-effects/package.nix
index 1cb0ad478ac4..d824d27a4b86 100644
--- a/pkgs/by-name/op/openrgb-plugin-effects/package.nix
+++ b/pkgs/by-name/op/openrgb-plugin-effects/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openrgb-plugin-effects";
-  version = "1.0";
+  version = "1.1";
 
   src = fetchFromGitLab {
     owner = "OpenRGBDevelopers";
     repo = "OpenRGBEffectsPlugin";
     tag = "release_${finalAttrs.version}";
-    hash = "sha256-+LUP/KVKU7taHIOd274dbcaq/uljACTj/y3TUoaf3iM=";
+    hash = "sha256-GLrwjfGlerR2gLBI9wYJ6sVWudc47QSV3Aoz9j3/wb0=";
     fetchSubmodules = true;
   };
 
