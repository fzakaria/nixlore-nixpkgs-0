From: "Brenton Simpson" <appsforartists@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] balatro: add appsforartists as co-maintainer
Date: Wed, 28 Jan 2026 20:53:32 +0000
Message-ID: <484854.patch.5869150fed00@nixpkgs.nixlore.dev>
In-Reply-To: <484854@nixpkgs.nixlore.dev>
References: <484854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484854/commits/5869150fed007a9386d1ccfac963aa3d2911c63e
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/balatro/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ba/balatro/package.nix b/pkgs/by-name/ba/balatro/package.nix
index ec56a60e8bda..98bbb722da7d 100644
--- a/pkgs/by-name/ba/balatro/package.nix
+++ b/pkgs/by-name/ba/balatro/package.nix
@@ -71,7 +71,10 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     license = lib.licenses.unfree;
     homepage = "https://store.steampowered.com/app/2379780/Balatro/";
-    maintainers = [ lib.maintainers.antipatico ];
+    maintainers = with lib.maintainers; [
+      antipatico
+      appsforartists
+    ];
     platforms = love.meta.platforms;
     mainProgram = "balatro";
   };
