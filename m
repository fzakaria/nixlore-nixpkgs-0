From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove henrikolsson
Date: Sat, 20 Jun 2026 20:21:03 +0000
Message-ID: <533717.patch.13e33998344c@nixpkgs.nixlore.dev>
In-Reply-To: <533717@nixpkgs.nixlore.dev>
References: <533717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533717/commits/13e33998344c4e64fb2aa4143520f579313315db
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix            | 6 ------
 pkgs/by-name/rn/rnnoise-plugin/package.nix | 1 -
 2 files changed, 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3b887d7d83a8..7639e5e319b4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10809,12 +10809,6 @@
     githubId = 328259;
     name = "Henning Kiel";
   };
-  henrikolsson = {
-    email = "henrik@fixme.se";
-    github = "henrikolsson";
-    githubId = 982322;
-    name = "Henrik Olsson";
-  };
   henrikvtcodes = {
     github = "henrikvtcodes";
     githubId = 22358337;
diff --git a/pkgs/by-name/rn/rnnoise-plugin/package.nix b/pkgs/by-name/rn/rnnoise-plugin/package.nix
index 557baba05b08..fa7bbb844468 100644
--- a/pkgs/by-name/rn/rnnoise-plugin/package.nix
+++ b/pkgs/by-name/rn/rnnoise-plugin/package.nix
@@ -66,7 +66,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [
       panaeon
-      henrikolsson
       sciencentistguy
     ];
   };
