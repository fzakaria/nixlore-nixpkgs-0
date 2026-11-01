From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprpaper: 0.8.4 -> 0.8.5
Date: Sun, 01 Nov 2026 20:14:19 +0000
Message-ID: <581912.patch.80cd9d69e20c@nixpkgs.nixlore.dev>
In-Reply-To: <581912@nixpkgs.nixlore.dev>
References: <581912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581912/commits/80cd9d69e20cf13137f276c4351a55ef4cefde10
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprpaper/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hyprpaper/package.nix b/pkgs/by-name/hy/hyprpaper/package.nix
index 3e5d3c75f357..70f9252f8963 100644
--- a/pkgs/by-name/hy/hyprpaper/package.nix
+++ b/pkgs/by-name/hy/hyprpaper/package.nix
@@ -36,13 +36,13 @@
 
 gcc16Stdenv.mkDerivation (finalAttrs: {
   pname = "hyprpaper";
-  version = "0.8.4";
+  version = "0.8.5";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hyprpaper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/4eWbt5XtOHzw3C9U0XPtoy8io03GxrEBd9znWMacbY=";
+    hash = "sha256-lvfZGHZYGof4SoPjFs1Cv6xy/Km9/UyDeZn6mmedbzI=";
   };
 
   prePatch = ''
