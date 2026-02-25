From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove jsierles
Date: Wed, 25 Feb 2026 20:21:24 +0000
Message-ID: <494142.patch.6d9b08b6ad1b@nixpkgs.nixlore.dev>
In-Reply-To: <494142@nixpkgs.nixlore.dev>
References: <494142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494142/commits/6d9b08b6ad1b29508dce7e11b6e2ab1ddac66e3a
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix    | 7 -------
 pkgs/by-name/fl/flyctl/package.nix | 1 -
 2 files changed, 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7b0a07a7654a..7c6e228b7c08 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13166,13 +13166,6 @@
     githubId = 1186444;
     name = "James Short";
   };
-  jsierles = {
-    email = "joshua@hey.com";
-    matrix = "@jsierles:matrix.org";
-    name = "Joshua Sierles";
-    github = "jsierles";
-    githubId = 82;
-  };
   jsimonetti = {
     email = "jeroen+nixpkgs@simonetti.nl";
     matrix = "@jeroen:simonetti.nl";
diff --git a/pkgs/by-name/fl/flyctl/package.nix b/pkgs/by-name/fl/flyctl/package.nix
index 4f2e9b5b1446..1ce5bed22d28 100644
--- a/pkgs/by-name/fl/flyctl/package.nix
+++ b/pkgs/by-name/fl/flyctl/package.nix
@@ -84,7 +84,6 @@ buildGoModule rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       adtya
-      jsierles
       techknowlogick
       RaghavSood
       SchahinRohani
