From: "Joey" <joeykerp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] we10xos-cursors: update maintainers
Date: Sat, 03 Jan 2026 00:54:20 +0000
Message-ID: <476444.patch.10bb35752086@nixpkgs.nixlore.dev>
In-Reply-To: <476444@nixpkgs.nixlore.dev>
References: <476444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476444/commits/10bb35752086029cf7dcf441e611707272707984
X-GitHub-Login: spjoes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/we10xos-cursors/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/we/we10xos-cursors/package.nix b/pkgs/by-name/we/we10xos-cursors/package.nix
index 2194de6d19b4..034e2b042666 100644
--- a/pkgs/by-name/we/we10xos-cursors/package.nix
+++ b/pkgs/by-name/we/we10xos-cursors/package.nix
@@ -31,6 +31,6 @@ stdenvNoCC.mkDerivation {
     homepage = "https://github.com/yeyushengfan258/We10XOS-cursors";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.linux;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ persn ];
   };
 }
