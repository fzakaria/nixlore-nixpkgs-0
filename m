From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] qgit: drop markuskowa as maintainer
Date: Wed, 22 Apr 2026 19:44:58 +0000
Message-ID: <512498.patch.5907e1cb7961@nixpkgs.nixlore.dev>
In-Reply-To: <512498@nixpkgs.nixlore.dev>
References: <512498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512498/commits/5907e1cb79619b90761d9d4f0196026d918e8e37
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qg/qgit/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/qg/qgit/package.nix b/pkgs/by-name/qg/qgit/package.nix
index e01cf9c46780..9cb602fe6834 100644
--- a/pkgs/by-name/qg/qgit/package.nix
+++ b/pkgs/by-name/qg/qgit/package.nix
@@ -33,7 +33,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Graphical front-end to Git";
     maintainers = with lib.maintainers; [
       peterhoeg
-      markuskowa
     ];
     inherit (qt6.qtbase.meta) platforms;
     mainProgram = "qgit";
