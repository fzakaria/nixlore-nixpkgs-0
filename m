From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chuck: drop ftrvxmtrx as maintainer
Date: Sun, 23 Nov 2025 15:45:54 +0000
Message-ID: <464301.patch.f38e26a28b7a@nixpkgs.nixlore.dev>
In-Reply-To: <464301@nixpkgs.nixlore.dev>
References: <464301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464301/commits/f38e26a28b7a2bcc2cdca90e72818a2fa5018f2f
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

they haven't updated the package for like 2.5 years
---
 pkgs/by-name/ch/chuck/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/chuck/package.nix b/pkgs/by-name/ch/chuck/package.nix
index 981bc503daa3..d1a5e7919138 100644
--- a/pkgs/by-name/ch/chuck/package.nix
+++ b/pkgs/by-name/ch/chuck/package.nix
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
       mit
     ];
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ ftrvxmtrx ];
+    maintainers = [ ];
     mainProgram = "chuck";
   };
 })
