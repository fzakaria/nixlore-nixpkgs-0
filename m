From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jftui: enable darwin support
Date: Wed, 06 May 2026 11:01:58 +0000
Message-ID: <517271.patch.af4df060ce50@nixpkgs.nixlore.dev>
In-Reply-To: <517271@nixpkgs.nixlore.dev>
References: <517271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517271/commits/af4df060ce50a700ea13dc71e5330e3e50355678
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jf/jftui/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/jf/jftui/package.nix b/pkgs/by-name/jf/jftui/package.nix
index ac0bc0443921..fc6a07f08e43 100644
--- a/pkgs/by-name/jf/jftui/package.nix
+++ b/pkgs/by-name/jf/jftui/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/Aanok/jftui";
     license = lib.licenses.unlicense;
     maintainers = [ lib.maintainers.nyanloutre ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "jftui";
   };
 })
