From: "YoshiRulz" <OSSYoshiRulz+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] assetripper: Add ToasterUwU to maintainers
Date: Wed, 14 Jan 2026 07:19:03 +0000
Message-ID: <479953.patch.6e893ee96d91@nixpkgs.nixlore.dev>
In-Reply-To: <479953@nixpkgs.nixlore.dev>
References: <479953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479953/commits/6e893ee96d91ec2637063b129ff3a1938fe803a9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f3606fff287799f82479b8561b6b032dede4c966)
---
 pkgs/by-name/as/assetripper/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/as/assetripper/package.nix b/pkgs/by-name/as/assetripper/package.nix
index 60bbaf66fe02..583231463211 100644
--- a/pkgs/by-name/as/assetripper/package.nix
+++ b/pkgs/by-name/as/assetripper/package.nix
@@ -72,7 +72,10 @@ buildDotnetModule (finalAttrs: {
     homepage = "https://github.com/AssetRipper/AssetRipper";
     license = lib.licenses.gpl3Only;
     mainProgram = "AssetRipper";
-    maintainers = with lib.maintainers; [ YoshiRulz ];
+    maintainers = with lib.maintainers; [
+      YoshiRulz
+      toasteruwu
+    ];
     platforms = lib.platforms.unix;
     sourceProvenance = with lib.sourceTypes; [
       fromSource
