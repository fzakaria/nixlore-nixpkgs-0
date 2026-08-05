From: "iridiae" <264424593+iridiae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ftb-app: 1.27.2 -> 1.30.0
Date: Wed, 05 Aug 2026 17:32:52 +0000
Message-ID: <549604.patch.8032911c0542@nixpkgs.nixlore.dev>
In-Reply-To: <549604@nixpkgs.nixlore.dev>
References: <549604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549604/commits/8032911c054238f59e53204ab65565c4e83c3729
X-GitHub-Login: iridiae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ft/ftb-app/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ft/ftb-app/package.nix b/pkgs/by-name/ft/ftb-app/package.nix
index f64787188cb4..282dfd0fa47a 100644
--- a/pkgs/by-name/ft/ftb-app/package.nix
+++ b/pkgs/by-name/ft/ftb-app/package.nix
@@ -7,7 +7,7 @@
 }:
 let
   pname = "ftb-app";
-  version = "1.27.2";
+  version = "1.30.0";
 
   src =
     let
@@ -15,11 +15,11 @@ let
         {
           aarch64-linux = {
             url = "https://piston.feed-the-beast.com/app/ftb-app-linux-${version}-arm64.AppImage";
-            hash = "sha256-il7DIY1c5TDmRSzc86BTOCn4P20P3Wd4STkLGyFm2+c=";
+            hash = "sha256-ldH3LhdXwS3vhiUYA/DdO2l7tRpRMs0EC70eeNNHcSc=";
           };
           x86_64-linux = {
             url = "https://piston.feed-the-beast.com/app/ftb-app-linux-${version}-x86_64.AppImage";
-            hash = "sha256-35GEI1OBvVkUvHvQAzzGz8ux9h+5W3acH0Wr5VkqyBw=";
+            hash = "sha256-NsZXfQj6exU2JWHCT+/NQJ/ivjVrIWVU7lajeS4bDrY=";
           };
         }
         .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
