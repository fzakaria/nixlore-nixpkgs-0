From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libemf2svg: use lib.platforms.linux
Date: Thu, 15 Oct 2026 06:08:53 +0000
Message-ID: <574268.patch.aa30d1f94e0a@nixpkgs.nixlore.dev>
In-Reply-To: <574268@nixpkgs.nixlore.dev>
References: <574268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574268/commits/aa30d1f94e0abdde18b11d3f2fa11ccd4717ade6
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libemf2svg/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libemf2svg/package.nix b/pkgs/by-name/li/libemf2svg/package.nix
index 7e0bd86b7028..5601432aa4cf 100644
--- a/pkgs/by-name/li/libemf2svg/package.nix
+++ b/pkgs/by-name/li/libemf2svg/package.nix
@@ -36,6 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/kakwa/libemf2svg";
     maintainers = with lib.maintainers; [ erdnaxe ];
     license = lib.licenses.gpl2Only;
-    platforms = [ "x86_64-linux" ];
+    platforms = lib.platforms.linux;
   };
 })
