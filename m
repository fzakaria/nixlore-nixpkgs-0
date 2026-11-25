From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sox_ng: 14.8.1 -> 14.9.0.1
Date: Wed, 25 Nov 2026 04:20:21 +0000
Message-ID: <592812.patch.5ed93059e765@nixpkgs.nixlore.dev>
In-Reply-To: <592812@nixpkgs.nixlore.dev>
References: <592812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592812/commits/5ed93059e765668a6c862be91c327940b96fbf04
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sox_ng/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/sox_ng/package.nix b/pkgs/by-name/so/sox_ng/package.nix
index fa70573834b9..47727c288b74 100644
--- a/pkgs/by-name/so/sox_ng/package.nix
+++ b/pkgs/by-name/so/sox_ng/package.nix
@@ -49,13 +49,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sox";
-  version = "14.8.1";
+  version = "14.9.0.1";
 
   src = fetchFromCodeberg {
     owner = "sox_ng";
     repo = "sox_ng";
     tag = "sox_ng-${finalAttrs.version}";
-    hash = "sha256-dCpYG9iUS374cedXk2dSO8N4qifLCXqlXfoiyJsxMIo=";
+    hash = "sha256-E7OkpCMz8O8tTwXYhWG978qpeyPcr9oom/MZqGZDbFM=";
   };
 
   strictDeps = true;
