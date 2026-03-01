From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] x2goserver: drop maintainer averelld
Date: Sun, 01 Mar 2026 12:43:58 +0000
Message-ID: <495511.patch.29a69cb82b8d@nixpkgs.nixlore.dev>
In-Reply-To: <495511@nixpkgs.nixlore.dev>
References: <495511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495511/commits/29a69cb82b8d469b2f1d96eb22d137220bc0a30e
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/x2/x2goserver/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/x2/x2goserver/package.nix b/pkgs/by-name/x2/x2goserver/package.nix
index 8dfede10715a..f8be0279bf4a 100644
--- a/pkgs/by-name/x2/x2goserver/package.nix
+++ b/pkgs/by-name/x2/x2goserver/package.nix
@@ -163,6 +163,6 @@ stdenv.mkDerivation {
     homepage = "http://x2go.org/";
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [ averelld ];
+    maintainers = [ ];
   };
 }
