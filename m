From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/19] xdpyinfo: add booxter as maintainer
Date: Sat, 24 Oct 2026 05:56:39 +0000
Message-ID: <578179.patch.0d65a5e06b3e@nixpkgs.nixlore.dev>
In-Reply-To: <578179@nixpkgs.nixlore.dev>
References: <578179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578179/commits/0d65a5e06b3e050513164905605609ec333d0ddb
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xd/xdpyinfo/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xd/xdpyinfo/package.nix b/pkgs/by-name/xd/xdpyinfo/package.nix
index fab1d39b6e19..06652f872850 100644
--- a/pkgs/by-name/xd/xdpyinfo/package.nix
+++ b/pkgs/by-name/xd/xdpyinfo/package.nix
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://gitlab.freedesktop.org/xorg/app/xdpyinfo";
     license = lib.licenses.mitOpenGroup;
     mainProgram = "xdpyinfo";
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.booxter ];
     platforms = lib.platforms.unix;
   };
 })
