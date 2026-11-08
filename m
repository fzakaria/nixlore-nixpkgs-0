From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] asahi-audio: 4.1 -> 5.0
Date: Sun, 08 Nov 2026 00:19:31 +0000
Message-ID: <584768.patch.aee594db7d61@nixpkgs.nixlore.dev>
In-Reply-To: <584768@nixpkgs.nixlore.dev>
References: <584768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584768/commits/aee594db7d61aa163e76f1638955a2c2bc587f04
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Advertises support for M3.
Commit history also mentions a few microphone improvements.
---
 pkgs/by-name/as/asahi-audio/package.nix | 27 ++++++++++++-------------
 1 file changed, 13 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/as/asahi-audio/package.nix b/pkgs/by-name/as/asahi-audio/package.nix
index 7756ef888771..487a249f5f5d 100644
--- a/pkgs/by-name/as/asahi-audio/package.nix
+++ b/pkgs/by-name/as/asahi-audio/package.nix
@@ -9,13 +9,13 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "asahi-audio";
-  version = "4.1";
+  version = "5.0";
 
   src = fetchFromGitHub {
     owner = "AsahiLinux";
     repo = "asahi-audio";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4UOng1M/nVE/2OkKf+kqCdea4mUCvktW2M0x5Um4CPI=";
+    hash = "sha256-pa7a4nu2QN32LxOoU2jy4mm11scfUELaGfuDo5Ggroo=";
   };
 
   makeFlags = [
@@ -52,22 +52,21 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       purpose with a little bit of effort.
 
       Currently Supported Devices (speakers)
-        - MacBook Air (13-inch, M1, 2020)
-        - MacBook Air (13-inch, M2, 2022)
-        - MacBook Air (15-inch, M2, 2023)
+        - MacBook Air (13-inch, M1-M3)
+        - MacBook Air (15-inch, M2-M3)
         - MacBook Pro (13-inch, M1/M2, 2020/2022)
-        - MacBook Pro (14-inch, M1/M2 Pro/Max, 2021/2023)
-        - MacBook Pro (16-inch, M1/M2 Pro/Max, 2021/2023)
-        - Mac mini (M1/M2/M2 Pro, 2020/2023)
-        - Mac Studio (M1/M2 Max/Ultra, 2022/2023)
+        - MacBook Pro (14-inch, M3, M1-M3 Pro/Max)
+        - MacBook Pro (16-inch, M1-M3 Pro/Max)
+        - Mac mini (M1/M2/M2 Pro)
+        - Mac Studio (M1-M3 Max/Ultra)
 
       Currently Supported Devices (microphones)
-        - MacBook Air (13-inch, M1, 2020)
-        - MacBook Air (13-inch, M2, 2022)
-        - MacBook Air (15-inch, M2, 2023)
+        - MacBook Air (13-inch, M1-M3)
+        - MacBook Air (15-inch, M2-M3)
         - MacBook Pro (13-inch, M1/M2, 2020/2022)
-        - MacBook Pro (14-inch, M1/M2 Pro/Max, 2021/2023)
-        - MacBook Pro (16-inch, M1/M2 Pro/Max, 2021/2023)
+        - MacBook Pro (14-inch, M3, M1-M3 Pro/Max)
+        - MacBook Pro (16-inch, M1-M3 Pro/Max)
+
     '';
     homepage = "https://github.com/AsahiLinux/asahi-audio";
     changelog = "https://github.com/AsahiLinux/asahi-audio/releases/tag/v${finalAttrs.version}";
