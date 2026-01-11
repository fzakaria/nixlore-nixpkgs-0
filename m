From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] xeyes: adopt
Date: Sun, 11 Jan 2026 18:46:17 +0000
Message-ID: <479113.patch.c6188474e413@nixpkgs.nixlore.dev>
In-Reply-To: <479113@nixpkgs.nixlore.dev>
References: <479113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479113/commits/c6188474e4134298f40558722d0e98a9953cc4b9
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xeyes/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xe/xeyes/package.nix b/pkgs/by-name/xe/xeyes/package.nix
index b23c50e764ae..021f1043e942 100644
--- a/pkgs/by-name/xe/xeyes/package.nix
+++ b/pkgs/by-name/xe/xeyes/package.nix
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://gitlab.freedesktop.org/xorg/app/xeyes";
     license = lib.licenses.x11;
     mainProgram = "xeyes";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ mdaniels5757 ];
     platforms = lib.platforms.unix;
   };
 })
