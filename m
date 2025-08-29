From: "mourogurt" <maxis1191@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] qt6Packages.qodeassist-plugin: specify same platforms whitch are supported by the QtC
Date: Fri, 29 Aug 2025 17:07:58 +0000
Message-ID: <438322.patch.958ff5d36ebd@nixpkgs.nixlore.dev>
In-Reply-To: <438322@nixpkgs.nixlore.dev>
References: <438322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438322/commits/958ff5d36ebdd7c2a2f2db3e69b3c81ddf9f5330
X-GitHub-Login: mourogurt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qodeassist-plugin/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qodeassist-plugin/default.nix b/pkgs/development/libraries/qodeassist-plugin/default.nix
index 07cad76954ed..489716c2dcc9 100644
--- a/pkgs/development/libraries/qodeassist-plugin/default.nix
+++ b/pkgs/development/libraries/qodeassist-plugin/default.nix
@@ -72,6 +72,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/Palm1r/QodeAssist";
     license = lib.licenses.gpl3Only;
     maintainers = [ lib.maintainers.zatm8 ];
-    platforms = lib.platforms.linux;
+    platforms = qtcreator.meta.platforms;
   };
 })
