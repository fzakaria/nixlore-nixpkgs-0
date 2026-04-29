From: "Ricardo Pinto" <hessian_loom_0u@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop rmgpinto
Date: Wed, 29 Apr 2026 16:17:19 +0000
Message-ID: <514778.patch.0b6bcc156607@nixpkgs.nixlore.dev>
In-Reply-To: <514778@nixpkgs.nixlore.dev>
References: <514778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514778/commits/0b6bcc1566077804a8bc667503ce41da513e2ab8
X-GitHub-Login: rmgpinto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix  | 6 ------
 pkgs/by-name/te/tenv/package.nix | 1 -
 2 files changed, 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8e9718c9baea..bf7bf9c3a2ac 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -23361,12 +23361,6 @@
     githubId = 641278;
     name = "Robert T. McGibbon";
   };
-  rmgpinto = {
-    email = "hessian_loom_0u@icloud.com";
-    github = "rmgpinto";
-    githubId = 24584;
-    name = "Ricardo Gândara Pinto";
-  };
   rnhmjoj = {
     email = "rnhmjoj@inventati.org";
     matrix = "@rnhmjoj:eurofusion.eu";
diff --git a/pkgs/by-name/te/tenv/package.nix b/pkgs/by-name/te/tenv/package.nix
index c44d7a39193d..f0a959a69fb6 100644
--- a/pkgs/by-name/te/tenv/package.nix
+++ b/pkgs/by-name/te/tenv/package.nix
@@ -53,7 +53,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://tofuutils.github.io/tenv";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
-      rmgpinto
       nmishin
       kvendingoldo
     ];
