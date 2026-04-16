From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minecraft-server-hibernation: 2.5.0 -> 2.5.1
Date: Thu, 16 Apr 2026 19:39:49 +0000
Message-ID: <510695.patch.3acf3fd83c1f@nixpkgs.nixlore.dev>
In-Reply-To: <510695@nixpkgs.nixlore.dev>
References: <510695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510695/commits/3acf3fd83c1fb81fcf89f41adb9c8614d28568a6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minecraft-server-hibernation/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/minecraft-server-hibernation/package.nix b/pkgs/by-name/mi/minecraft-server-hibernation/package.nix
index 8c8b3c60650f..907124bbfc9a 100644
--- a/pkgs/by-name/mi/minecraft-server-hibernation/package.nix
+++ b/pkgs/by-name/mi/minecraft-server-hibernation/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "minecraft-server-hibernation";
-  version = "2.5.0";
+  version = "2.5.1";
 
   src = fetchFromGitHub {
     owner = "gekware";
     repo = "minecraft-server-hibernation";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-b6LeqjIraIasHBpaVgy8esl4NV8rdBrfO7ewgeIocS8=";
+    hash = "sha256-VLn/33g/y1blDIjBjriXvkRwK056ILftiB/dwoargFY=";
   };
 
   vendorHash = null;
