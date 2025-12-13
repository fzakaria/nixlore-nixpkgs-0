From: "user" <email@generic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] add maintainer to package
Date: Sat, 13 Dec 2025 01:23:58 +0000
Message-ID: <470318.patch.82e419297ec4@nixpkgs.nixlore.dev>
In-Reply-To: <470318@nixpkgs.nixlore.dev>
References: <470318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470318/commits/82e419297ec4666a11abe3ba5f3b2a39f4cc1a12
X-GitHub-Login: UndefProphet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hatsune-miku-linux-cursors/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ha/hatsune-miku-linux-cursors/package.nix b/pkgs/by-name/ha/hatsune-miku-linux-cursors/package.nix
index 1136e8f25bb3..dac3845af748 100644
--- a/pkgs/by-name/ha/hatsune-miku-linux-cursors/package.nix
+++ b/pkgs/by-name/ha/hatsune-miku-linux-cursors/package.nix
@@ -34,5 +34,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://github.com/supermariofps/hatsune-miku-windows-linux-cursors";
     license = lib.licenses.unlicense;
     platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.civilterrorist ];
   };
 })
\ No newline at end of file
