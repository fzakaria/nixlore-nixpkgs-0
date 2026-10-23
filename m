From: "Aveline Noir" <jm5905938@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] xnbd: add jm5905938 as maintainer
Date: Fri, 23 Oct 2026 10:48:46 +0000
Message-ID: <577754.patch.54987adbfb02@nixpkgs.nixlore.dev>
In-Reply-To: <577754@nixpkgs.nixlore.dev>
References: <577754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577754/commits/54987adbfb02760acc8621c450f2fe2ab2669db4
X-GitHub-Login: avlnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xn/xnbd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xn/xnbd/package.nix b/pkgs/by-name/xn/xnbd/package.nix
index 39b92afc9f26..37648996b5e6 100644
--- a/pkgs/by-name/xn/xnbd/package.nix
+++ b/pkgs/by-name/xn/xnbd/package.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://bitbucket.org/hirofuchi/xnbd";
     description = "Yet another NBD (Network Block Device) server program";
     license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.jm5905938 ];
     platforms = lib.platforms.linux;
   };
 })
