From: "Ivan Jager" <aij+git@mrph.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmrig-proxy: unmaintain
Date: Sat, 22 Aug 2026 16:01:13 +0000
Message-ID: <555435.patch.07b7b3ac2204@nixpkgs.nixlore.dev>
In-Reply-To: <555435@nixpkgs.nixlore.dev>
References: <555435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555435/commits/07b7b3ac22044b279e5dc507e5b6a0b9c36dd3d4
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am no longer using xmrig-proxy, nor any other crypto-mining software.
---
 pkgs/by-name/xm/xmrig-proxy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xm/xmrig-proxy/package.nix b/pkgs/by-name/xm/xmrig-proxy/package.nix
index 70af5d2d7337..fa34165c481e 100644
--- a/pkgs/by-name/xm/xmrig-proxy/package.nix
+++ b/pkgs/by-name/xm/xmrig-proxy/package.nix
@@ -50,6 +50,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "xmrig-proxy";
     homepage = "https://github.com/xmrig/xmrig-proxy";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ aij ];
+    maintainers = [ ];
   };
 })
