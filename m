From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libspectrum: add iedame to maintainers
Date: Thu, 10 Dec 2026 10:40:25 +0000
Message-ID: <600278.patch.1389aecf56bc@nixpkgs.nixlore.dev>
In-Reply-To: <600278@nixpkgs.nixlore.dev>
References: <600278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600278/commits/1389aecf56bce03d20b8985a7e6676689c9ea407
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/li/libspectrum/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libspectrum/package.nix b/pkgs/by-name/li/libspectrum/package.nix
index 9dbe874426df..862a81acaeff 100644
--- a/pkgs/by-name/li/libspectrum/package.nix
+++ b/pkgs/by-name/li/libspectrum/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://fuse-emulator.sourceforge.net/libspectrum.php";
     changelog = "https://sourceforge.net/p/fuse-emulator/libspectrum/ci/libspectrum-${finalAttrs.version}/tree/ChangeLog";
     license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ iedame ];
     platforms = lib.platforms.unix;
     pkgConfigModules = [ "libspectrum" ];
   };
