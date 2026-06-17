From: "superherointj" <sergiomarcelo@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] godot: remove superherointj from maintainers
Date: Wed, 17 Jun 2026 15:41:31 +0000
Message-ID: <532708.patch.6b011c1fd98a@nixpkgs.nixlore.dev>
In-Reply-To: <532708@nixpkgs.nixlore.dev>
References: <532708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532708/commits/6b011c1fd98a69053a372de48b2777618e540373
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/godot/common.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
index f2d068f68adc..a7b38916f72b 100644
--- a/pkgs/development/tools/godot/common.nix
+++ b/pkgs/development/tools/godot/common.nix
@@ -768,7 +768,6 @@ let
           maintainers = with lib.maintainers; [
             corngood
             shiryel
-            superherointj
           ];
           mainProgram = "godot${suffix}";
         };
