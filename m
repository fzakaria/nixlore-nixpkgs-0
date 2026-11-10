From: "Alexander Sergeev" <etc9053@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doublecmd: add gordon01 as a maintainer
Date: Tue, 10 Nov 2026 20:20:56 +0000
Message-ID: <586365.patch.72bf7674f548@nixpkgs.nixlore.dev>
In-Reply-To: <586365@nixpkgs.nixlore.dev>
References: <586365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586365/commits/72bf7674f54849193cc34d80e5e4254ea7c7e257
X-GitHub-Login: Gordon01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doublecmd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/doublecmd/package.nix b/pkgs/by-name/do/doublecmd/package.nix
index ce8398cfac85..35cf4d8bd603 100644
--- a/pkgs/by-name/do/doublecmd/package.nix
+++ b/pkgs/by-name/do/doublecmd/package.nix
@@ -104,7 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Two-panel graphical file manager written in Pascal";
     license = lib.licenses.gpl2Plus;
     mainProgram = "doublecmd";
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.gordon01 ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
