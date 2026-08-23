From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] koboldcpp: remove inactive maintainer
Date: Sun, 23 Aug 2026 23:22:34 +0000
Message-ID: <555890.patch.67611cfa84c6@nixpkgs.nixlore.dev>
In-Reply-To: <555890@nixpkgs.nixlore.dev>
References: <555890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555890/commits/67611cfa84c60a091b019b116592e1e702274545
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last nixpkgs interaction for maxstrid was on 2024-05-28:
https://github.com/NixOS/nixpkgs/pull/315349#pullrequestreview-2082974013
---
 pkgs/by-name/ko/koboldcpp/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
index daede2d069c3..8c529cc81027 100644
--- a/pkgs/by-name/ko/koboldcpp/package.nix
+++ b/pkgs/by-name/ko/koboldcpp/package.nix
@@ -132,7 +132,6 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.agpl3Only;
     mainProgram = "koboldcpp";
     maintainers = with lib.maintainers; [
-      maxstrid
       _4evy
     ];
     platforms = lib.platforms.unix;
