From: "Nova Hahn" <mail@novahahn.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rimsort: Remove icon extension in desktop item
Date: Wed, 01 Oct 2025 13:07:41 +0000
Message-ID: <447727.patch.da238bcf7f53@nixpkgs.nixlore.dev>
In-Reply-To: <447727@nixpkgs.nixlore.dev>
References: <447727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447727/commits/da238bcf7f535cc4eeb72dd0ea165715b5817756
X-GitHub-Login: novahahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rimsort/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ri/rimsort/package.nix b/pkgs/by-name/ri/rimsort/package.nix
index b630ef54e8ff..562cd797a68b 100644
--- a/pkgs/by-name/ri/rimsort/package.nix
+++ b/pkgs/by-name/ri/rimsort/package.nix
@@ -137,7 +137,7 @@ stdenv.mkDerivation {
       name = "RimSort";
       desktopName = "RimSort";
       exec = "rimsort";
-      icon = "rimsort.png";
+      icon = "rimsort";
       comment = "RimWorld Mod Manager";
       categories = [ "Game" ];
     })
