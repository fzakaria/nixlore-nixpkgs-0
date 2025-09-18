From: "Vitor Amorim Pavan" <59029586+vitorpavani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Add maintainer to freelens package
Date: Thu, 18 Sep 2025 12:07:28 +0000
Message-ID: <444011.patch.5358374d1cea@nixpkgs.nixlore.dev>
In-Reply-To: <444011@nixpkgs.nixlore.dev>
References: <444011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444011/commits/5358374d1cea8af066698324fcd785dd0bf28066
X-GitHub-Login: vitorpavani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freelens/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fr/freelens/package.nix b/pkgs/by-name/fr/freelens/package.nix
index 4e310a397d12..592411e5c206 100644
--- a/pkgs/by-name/fr/freelens/package.nix
+++ b/pkgs/by-name/fr/freelens/package.nix
@@ -34,6 +34,7 @@ appimageTools.wrapType2 {
     changelog = "https://github.com/freelensapp/freelens/releases/tag/v${version}";
     license = lib.licenses.mit;
     mainProgram = "freelens";
+    maintainers = with lib.maintainers; [ vitorpavani ];
     platforms = [ "x86_64-linux" ];
 
   };
