From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] httrack: add changelog to meta
Date: Wed, 26 Aug 2026 22:38:41 +0000
Message-ID: <556845.patch.95fb1437657b@nixpkgs.nixlore.dev>
In-Reply-To: <556845@nixpkgs.nixlore.dev>
References: <556845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556845/commits/95fb1437657b5efa975f3fe301d81eec098ea6b6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/httrack/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ht/httrack/package.nix b/pkgs/by-name/ht/httrack/package.nix
index fdc52a382fb7..511dd53fbbca 100644
--- a/pkgs/by-name/ht/httrack/package.nix
+++ b/pkgs/by-name/ht/httrack/package.nix
@@ -35,6 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Easy-to-use offline browser / website mirroring utility";
     homepage = "https://www.httrack.com";
+    changelog = "https://github.com/xroche/httrack/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [ tbutter ];
     platforms = with lib.platforms; unix;
