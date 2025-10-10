From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spotify/darwin: add maintainer iedame
Date: Fri, 10 Oct 2025 21:41:49 +0000
Message-ID: <450809.patch.35df07c94527@nixpkgs.nixlore.dev>
In-Reply-To: <450809@nixpkgs.nixlore.dev>
References: <450809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450809/commits/35df07c945272724789bbea2ca50a919d3f3b863
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotify/darwin.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sp/spotify/darwin.nix b/pkgs/by-name/sp/spotify/darwin.nix
index 9450a009b9be..3620e348bdbd 100644
--- a/pkgs/by-name/sp/spotify/darwin.nix
+++ b/pkgs/by-name/sp/spotify/darwin.nix
@@ -48,6 +48,7 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [
       matteopacini
       Enzime
+      iedame
     ];
   };
 }
