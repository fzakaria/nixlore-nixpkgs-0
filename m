From: "AhmedAmrNabil" <ahmedamr24680@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gpu-screen-recorder-gtk: update platform to lib.platforms.linux
Date: Thu, 14 May 2026 23:14:10 +0000
Message-ID: <520251.patch.b6d824dc4028@nixpkgs.nixlore.dev>
In-Reply-To: <520251@nixpkgs.nixlore.dev>
References: <520251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520251/commits/b6d824dc4028e13cdb199177ff46fbe3744e2209
X-GitHub-Login: AhmedAmrNabil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpu-screen-recorder-gtk/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gp/gpu-screen-recorder-gtk/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-gtk/package.nix
index c3362239ef52..031206fc8b8d 100644
--- a/pkgs/by-name/gp/gpu-screen-recorder-gtk/package.nix
+++ b/pkgs/by-name/gp/gpu-screen-recorder-gtk/package.nix
@@ -80,6 +80,6 @@ stdenv.mkDerivation (finalAttrs: {
       babbaj
       js6pak
     ];
-    platforms = [ "x86_64-linux" ];
+    platforms = lib.platforms.linux;
   };
 })
