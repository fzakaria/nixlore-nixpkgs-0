From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] your_spotify: add miniharinn as co-maintainer
Date: Wed, 28 Jan 2026 10:58:47 +0000
Message-ID: <484691.patch.d86007e114aa@nixpkgs.nixlore.dev>
In-Reply-To: <484691@nixpkgs.nixlore.dev>
References: <484691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484691/commits/d86007e114aace19c20406e77e347ae3e7444038
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/your_spotify/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/yo/your_spotify/package.nix b/pkgs/by-name/yo/your_spotify/package.nix
index 83fe39de047d..6d55b44c6b15 100644
--- a/pkgs/by-name/yo/your_spotify/package.nix
+++ b/pkgs/by-name/yo/your_spotify/package.nix
@@ -82,7 +82,10 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/Yooooomi/your_spotify/releases/tag/${finalAttrs.version}";
     description = "Self-hosted application that tracks what you listen and offers you a dashboard to explore statistics about it";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ patrickdag ];
+    maintainers = with lib.maintainers; [
+      patrickdag
+      miniharinn
+    ];
     mainProgram = "your_spotify_server";
   };
 })
