From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] spotify: add myself as maintainer
Date: Tue, 18 Aug 2026 16:43:08 +0000
Message-ID: <553987.patch.81607b494169@nixpkgs.nixlore.dev>
In-Reply-To: <553987@nixpkgs.nixlore.dev>
References: <553987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553987/commits/81607b494169e69beae272e89c352a09ecf50c5d
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotify/linux.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sp/spotify/linux.nix b/pkgs/by-name/sp/spotify/linux.nix
index fc0db0375322..abc5f42efc10 100644
--- a/pkgs/by-name/sp/spotify/linux.nix
+++ b/pkgs/by-name/sp/spotify/linux.nix
@@ -215,6 +215,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = meta // {
     maintainers = with lib.maintainers; [
+      letgamer
       ma27
     ];
   };
