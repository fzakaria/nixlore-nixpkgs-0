From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove adtya
Date: Fri, 27 Feb 2026 19:26:47 +0000
Message-ID: <494914.patch.9f1f164e64a7@nixpkgs.nixlore.dev>
In-Reply-To: <494914@nixpkgs.nixlore.dev>
References: <494914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494914/commits/9f1f164e64a737285f987b33ff5eb0b0ec46926f
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix          | 7 -------
 pkgs/by-name/fl/flyctl/package.nix       | 1 -
 pkgs/by-name/sm/smc-chilanka/package.nix | 2 +-
 pkgs/by-name/sm/smc-manjari/package.nix  | 2 +-
 pkgs/by-name/zs/zs/package.nix           | 2 +-
 5 files changed, 3 insertions(+), 11 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 731e0b0c7967..f8276c1c6c19 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -703,13 +703,6 @@
     githubId = 315003;
     name = "Adam Saponara";
   };
-  adtya = {
-    email = "adtya@adtya.xyz";
-    github = "adtya";
-    githubId = 22346805;
-    name = "Adithya Nair";
-    keys = [ { fingerprint = "51E4 F5AB 1B82 BE45 B422  9CC2 43A5 E25A A5A2 7849"; } ];
-  };
   aduh95 = {
     email = "duhamelantoine1995@gmail.com";
     github = "aduh95";
diff --git a/pkgs/by-name/fl/flyctl/package.nix b/pkgs/by-name/fl/flyctl/package.nix
index 6891692999e1..245e0b9aff68 100644
--- a/pkgs/by-name/fl/flyctl/package.nix
+++ b/pkgs/by-name/fl/flyctl/package.nix
@@ -92,7 +92,6 @@ buildGoModule rec {
     homepage = "https://fly.io/";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
-      adtya
       techknowlogick
       RaghavSood
       SchahinRohani
diff --git a/pkgs/by-name/sm/smc-chilanka/package.nix b/pkgs/by-name/sm/smc-chilanka/package.nix
index d959b9740b55..bc25734b30f5 100644
--- a/pkgs/by-name/sm/smc-chilanka/package.nix
+++ b/pkgs/by-name/sm/smc-chilanka/package.nix
@@ -44,6 +44,6 @@ stdenvNoCC.mkDerivation rec {
     description = "Chilanka Malayalam Typeface";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ adtya ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/sm/smc-manjari/package.nix b/pkgs/by-name/sm/smc-manjari/package.nix
index 1038167b8346..d8e88e2e24e2 100644
--- a/pkgs/by-name/sm/smc-manjari/package.nix
+++ b/pkgs/by-name/sm/smc-manjari/package.nix
@@ -44,6 +44,6 @@ stdenvNoCC.mkDerivation rec {
     description = "Manjari Malayalam Typeface";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ adtya ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/zs/zs/package.nix b/pkgs/by-name/zs/zs/package.nix
index 5e41e7b06215..1a07ada5be0d 100644
--- a/pkgs/by-name/zs/zs/package.nix
+++ b/pkgs/by-name/zs/zs/package.nix
@@ -41,7 +41,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://git.mills.io/prologic/zs";
     changelog = "https://git.mills.io/prologic/zs/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ adtya ];
+    maintainers = [ ];
     mainProgram = "zs";
   };
 })
