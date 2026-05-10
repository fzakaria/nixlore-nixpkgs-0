From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] zsh-powerlevel10k: remove changelog
Date: Sun, 10 May 2026 11:47:28 +0000
Message-ID: <518666.patch.f48c4348207b@nixpkgs.nixlore.dev>
In-Reply-To: <518666@nixpkgs.nixlore.dev>
References: <518666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518666/commits/f48c4348207b9d1922590326ad4b745f213e62e7
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

versions after 1.20 are not tagged and not logged anywhere
---
 pkgs/by-name/zs/zsh-powerlevel10k/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/zs/zsh-powerlevel10k/package.nix b/pkgs/by-name/zs/zsh-powerlevel10k/package.nix
index cbc33168774e..d1b7c03b4623 100644
--- a/pkgs/by-name/zs/zsh-powerlevel10k/package.nix
+++ b/pkgs/by-name/zs/zsh-powerlevel10k/package.nix
@@ -43,7 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    changelog = "https://github.com/romkatv/powerlevel10k/releases/tag/v${finalAttrs.version}";
     description = "Fast reimplementation of Powerlevel9k ZSH theme";
     longDescription = ''
       To make use of this derivation, use
