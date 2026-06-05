From: "Jan-Niklas Burfeind" <git@aiyionpri.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xev: adopt
Date: Fri, 05 Jun 2026 23:34:50 +0000
Message-ID: <528623.patch.4c4629059d23@nixpkgs.nixlore.dev>
In-Reply-To: <528623@nixpkgs.nixlore.dev>
References: <528623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528623/commits/4c4629059d23a42f12dbd501acddddd371cfa70d
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xev/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xe/xev/package.nix b/pkgs/by-name/xe/xev/package.nix
index 06c7bd4b6d15..a99d8f00a063 100644
--- a/pkgs/by-name/xe/xev/package.nix
+++ b/pkgs/by-name/xe/xev/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://gitlab.freedesktop.org/xorg/app/xev";
     license = lib.licenses.x11;
     mainProgram = "xev";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ aiyion ];
     platforms = lib.platforms.unix;
   };
 })
