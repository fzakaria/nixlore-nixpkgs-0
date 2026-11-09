From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ganttproject-bin: 3.3.3316 -> 3.3.3323
Date: Mon, 09 Nov 2026 01:13:00 +0000
Message-ID: <585209.patch.b6e8b946872d@nixpkgs.nixlore.dev>
In-Reply-To: <585209@nixpkgs.nixlore.dev>
References: <585209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585209/commits/b6e8b946872dcf471f903804accd301c7c5ca83b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/ganttproject-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/ganttproject-bin/package.nix b/pkgs/by-name/ga/ganttproject-bin/package.nix
index 1dff9cf909b4..faf4fc573ed0 100644
--- a/pkgs/by-name/ga/ganttproject-bin/package.nix
+++ b/pkgs/by-name/ga/ganttproject-bin/package.nix
@@ -13,12 +13,12 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ganttproject-bin";
-  version = "3.3.3316";
+  version = "3.3.3323";
 
   src = fetchzip {
     url = "https://dl.ganttproject.biz/ganttproject-${finalAttrs.version}/ganttproject-${finalAttrs.version}.zip";
     stripRoot = false;
-    hash = "sha256-tiEq/xdC0gXiUInLS9xGR/vI/BpdSA+mSf5yukuejc4=";
+    hash = "sha256-tOMx1aYTfD7l7pXYJVdf8GdiXaJkG/qk5xil4sjehcM=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
