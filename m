From: "quartz" <weirdrock@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bluej: add weirdrock as maintainer, remove chvp
Date: Wed, 10 Sep 2025 01:30:07 +0000
Message-ID: <441639.patch.fa96b456b33a@nixpkgs.nixlore.dev>
In-Reply-To: <441639@nixpkgs.nixlore.dev>
References: <441639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441639/commits/fa96b456b33ac68d83e85e60ac0ced0c4bebf0ae
X-GitHub-Login: weirdrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluej/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bl/bluej/package.nix b/pkgs/by-name/bl/bluej/package.nix
index 96d767e2d4da..e4a97dbe2d0a 100644
--- a/pkgs/by-name/bl/bluej/package.nix
+++ b/pkgs/by-name/bl/bluej/package.nix
@@ -102,7 +102,7 @@ stdenv.mkDerivation (finalAttrs: {
       classpathException20
     ];
     mainProgram = "bluej";
-    maintainers = with lib.maintainers; [ chvp ];
+    maintainers = with lib.maintainers; [ weirdrock ];
     platforms = lib.platforms.linux;
   };
 
