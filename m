From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] dnscrypt-proxy: remove unneeded with
Date: Wed, 25 Nov 2026 23:34:13 +0000
Message-ID: <593341.patch.0a2fec8fe3d6@nixpkgs.nixlore.dev>
In-Reply-To: <593341@nixpkgs.nixlore.dev>
References: <593341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593341/commits/0a2fec8fe3d641266e5eba7c124e651fae6b3e4b
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnscrypt-proxy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dn/dnscrypt-proxy/package.nix b/pkgs/by-name/dn/dnscrypt-proxy/package.nix
index ba9144f278f9..159e6bad71a8 100644
--- a/pkgs/by-name/dn/dnscrypt-proxy/package.nix
+++ b/pkgs/by-name/dn/dnscrypt-proxy/package.nix
@@ -46,6 +46,6 @@ buildGoModule (finalAttrs: {
       waynr
     ];
     mainProgram = "dnscrypt-proxy";
-    platforms = with lib.platforms; unix;
+    platforms = lib.platforms.unix;
   };
 })
