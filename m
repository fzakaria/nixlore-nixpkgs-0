From: "superherointj" <sergiomarcelo@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] godot: add superherointj as maintainer
Date: Sat, 07 Mar 2026 18:08:47 +0000
Message-ID: <497656.patch.de99cf3b058c@nixpkgs.nixlore.dev>
In-Reply-To: <497656@nixpkgs.nixlore.dev>
References: <497656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497656/commits/de99cf3b058cda321a66d24f3a7ab698c5c4bd25
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/godot/common.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
index 44be2ac732af..063f79920e13 100644
--- a/pkgs/development/tools/godot/common.nix
+++ b/pkgs/development/tools/godot/common.nix
@@ -774,8 +774,9 @@ let
             "aarch64-darwin"
           ];
           maintainers = with lib.maintainers; [
-            shiryel
             corngood
+            shiryel
+            superherointj
           ];
           mainProgram = "godot${suffix}";
         };
