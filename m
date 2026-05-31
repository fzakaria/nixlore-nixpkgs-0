From: "IogaMaster" <iogamastercode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wlogout: add iogamaster to maintainers
Date: Sun, 31 May 2026 23:33:24 +0000
Message-ID: <526543.patch.c730f4967b64@nixpkgs.nixlore.dev>
In-Reply-To: <526543@nixpkgs.nixlore.dev>
References: <526543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526543/commits/c730f4967b648439ca3e2b42b8e30cf0f90cd4b4
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wlogout/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wl/wlogout/package.nix b/pkgs/by-name/wl/wlogout/package.nix
index 1dcacdf2bcdb..fdf770a63fe7 100644
--- a/pkgs/by-name/wl/wlogout/package.nix
+++ b/pkgs/by-name/wl/wlogout/package.nix
@@ -81,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/ArtsyMacaw/wlogout/releases/tag/${finalAttrs.src.rev}";
     license = with lib.licenses; [ mit ];
     mainProgram = "wlogout";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ iogamaster ];
     inherit (wayland.meta) platforms;
   };
 })
