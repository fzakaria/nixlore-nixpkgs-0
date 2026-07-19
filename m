From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] maintainers: add mate-linux
Date: Sun, 19 Jul 2026 16:15:07 +0000
Message-ID: <543540.patch.44b03cb7ce5d@nixpkgs.nixlore.dev>
In-Reply-To: <543540@nixpkgs.nixlore.dev>
References: <543540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543540/commits/44b03cb7ce5dc7596a5c4c3300b8b33b8bf95544
X-GitHub-Login: MATE-linux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix         | 6 ++++++
 pkgs/by-name/ex/extera-next/package.nix | 4 +---
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index fbc686a01017..1b790a639157 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17444,6 +17444,12 @@
     githubId = 24750154;
     name = "Matei Dibu";
   };
+  mate-linux = {
+    email = "mdontsov2010@gmail.com";
+    github = "MATE-linux";
+    githubId = 202146672;
+    name = "Matvey Dontsov";
+  };
   matejc = {
     email = "cotman.matej@gmail.com";
     github = "matejc";
diff --git a/pkgs/by-name/ex/extera-next/package.nix b/pkgs/by-name/ex/extera-next/package.nix
index d2d7beaf1e5f..f73bff9792ca 100644
--- a/pkgs/by-name/ex/extera-next/package.nix
+++ b/pkgs/by-name/ex/extera-next/package.nix
@@ -66,9 +66,7 @@ flutter341.buildFlutterApplication (
       description = "A feature-rich [matrix] client made in Flutter";
       homepage = "https://extera.xyz/";
       license = lib.licenses.agpl3Plus;
-      maintainers = with lib.maintainers; [
-        MATE-linux
-      ];
+      maintainers = with lib.maintainers; [ mate-linux ];
       badPlatforms = lib.platforms.darwin;
       platforms = lib.platforms.linux;
     }
