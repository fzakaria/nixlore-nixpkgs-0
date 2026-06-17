From: "superherointj" <sergiomarcelo@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] openspec: remove superherointj from maintainers
Date: Wed, 17 Jun 2026 15:41:23 +0000
Message-ID: <532708.patch.eb1492622e72@nixpkgs.nixlore.dev>
In-Reply-To: <532708@nixpkgs.nixlore.dev>
References: <532708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532708/commits/eb1492622e72f4a24fae693d36e41d72c227b888
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openspec/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/openspec/package.nix b/pkgs/by-name/op/openspec/package.nix
index c8c48047f71c..47133c832d37 100644
--- a/pkgs/by-name/op/openspec/package.nix
+++ b/pkgs/by-name/op/openspec/package.nix
@@ -76,10 +76,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "AI-native system for spec-driven development";
     homepage = "https://github.com/Fission-AI/OpenSpec";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      kalbasit
-      superherointj
-    ];
+    maintainers = with lib.maintainers; [ kalbasit ];
     platforms = lib.platforms.all;
     mainProgram = "openspec";
   };
