From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] supercollider: add liff as a maintainer
Date: Sun, 17 Aug 2025 10:36:11 +0000
Message-ID: <434444.patch.1db34cb91aef@nixpkgs.nixlore.dev>
In-Reply-To: <434444@nixpkgs.nixlore.dev>
References: <434444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434444/commits/1db34cb91aef6128a4cc4a60f183799197966dbc
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/supercollider/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/su/supercollider/package.nix b/pkgs/by-name/su/supercollider/package.nix
index 6c4b3810e358..7063c39fc5cc 100644
--- a/pkgs/by-name/su/supercollider/package.nix
+++ b/pkgs/by-name/su/supercollider/package.nix
@@ -120,7 +120,9 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://supercollider.github.io";
     changelog = "https://github.com/supercollider/supercollider/blob/Version-${finalAttrs.version}/CHANGELOG.md";
     mainProgram = "scide";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      liff
+    ];
     license = licenses.gpl3Plus;
     platforms = platforms.linux;
   };
