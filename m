From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/20] bullet: fix homepage
Date: Sat, 26 Sep 2026 10:23:31 +0000
Message-ID: <567135.patch.68b4e4b201a5@nixpkgs.nixlore.dev>
In-Reply-To: <567135@nixpkgs.nixlore.dev>
References: <567135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567135/commits/68b4e4b201a5de937d1f35c44f38b4d41c1c9682
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bullet/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bu/bullet/package.nix b/pkgs/by-name/bu/bullet/package.nix
index ed46639f290b..0cb491932a32 100644
--- a/pkgs/by-name/bu/bullet/package.nix
+++ b/pkgs/by-name/bu/bullet/package.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
       Bullet 3D Game Multiphysics Library provides state of the art collision
       detection, soft body and rigid body dynamics.
     '';
-    homepage = "http://bulletphysics.org";
+    homepage = "https://github.com/bulletphysics/bullet3";
     license = lib.licenses.zlib;
     maintainers = with lib.maintainers; [ aforemny ];
     platforms = lib.platforms.unix;
