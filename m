From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dwm: add maintainer gepbird
Date: Sat, 01 Aug 2026 09:35:39 +0000
Message-ID: <548021.patch.a4d7d24ec56f@nixpkgs.nixlore.dev>
In-Reply-To: <548021@nixpkgs.nixlore.dev>
References: <548021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548021/commits/a4d7d24ec56f993680524efdf8b8ece37141712e
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dw/dwm/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/dw/dwm/package.nix b/pkgs/by-name/dw/dwm/package.nix
index 92b0dfc05b1c..c5200a40e016 100644
--- a/pkgs/by-name/dw/dwm/package.nix
+++ b/pkgs/by-name/dw/dwm/package.nix
@@ -74,5 +74,8 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
     mainProgram = "dwm";
+    maintainers = with lib.maintainers; [
+      gepbird
+    ];
   };
 })
