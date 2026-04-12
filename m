From: "asdfer-1234" <sh__lv@naver.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tetrio-plus: 0.27.7 -> 0.28.1
Date: Sun, 12 Apr 2026 15:53:30 +0000
Message-ID: <509295.patch.90a23bb3425c@nixpkgs.nixlore.dev>
In-Reply-To: <509295@nixpkgs.nixlore.dev>
References: <509295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509295/commits/90a23bb3425c50e5454c035e59283bf46ee23483
X-GitHub-Login: asdfer-1234
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tetrio-plus/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/te/tetrio-plus/package.nix b/pkgs/by-name/te/tetrio-plus/package.nix
index 9a7b02447a14..29a5f83eb8b4 100644
--- a/pkgs/by-name/te/tetrio-plus/package.nix
+++ b/pkgs/by-name/te/tetrio-plus/package.nix
@@ -13,19 +13,19 @@
 }:
 
 let
-  version = "0.27.7";
+  version = "0.28.1";
   tag = "electron-v${version}-tetrio-v${tetrio-desktop.version}";
 
   src = fetchFromGitLab {
     owner = "UniQMG";
     repo = "tetrio-plus";
     inherit tag;
-    hash = "sha256-AEn1TrC0hUVRgfL2QZ5TMN8pTOm36zpHr2b/LqQp5RY=";
+    hash = "sha256-+yOqHH/RtzjVKHVpVsw2RhECMskCyAyWnjBJNslbGaw=";
   };
 
   offlineCache = fetchYarnDeps {
     yarnLock = "${src}/resources/desktop-ci/yarn.lock";
-    hash = "sha256-LfUC2bkUX+sFq3vMMOC1YVYbpDxUSnLO9GiKdoQBdAw=";
+    hash = "sha256-ZU4ObEpJwnC71V5IemG5XWNbX/xvlWdKsXulus7ec5A=";
   };
 
 in
@@ -106,6 +106,5 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     maintainers = with lib.maintainers; [ huantian ];
     platforms = lib.platforms.linux;
-    broken = true; # not yet updated for tetrio-desktop v10
   };
 })
