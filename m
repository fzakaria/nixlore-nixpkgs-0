From: "Tim Lanzinger" <tim.lanzinger@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove Golo300
Date: Wed, 01 Apr 2026 09:01:52 +0000
Message-ID: <505650.patch.c9a4d6b88f69@nixpkgs.nixlore.dev>
In-Reply-To: <505650@nixpkgs.nixlore.dev>
References: <505650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505650/commits/c9a4d6b88f69ee96315d7cd2d33a5c174f4a195f
X-GitHub-Login: Golo300
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix   | 6 ------
 pkgs/by-name/st/stash/package.nix | 1 -
 2 files changed, 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2b62ca129882..4432311f920d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9880,12 +9880,6 @@
     name = "Maximilian Siling";
     keys = [ { fingerprint = "0BAF 2D87 CB43 746F 6237  2D78 DE60 31AB A0BB 269A"; } ];
   };
-  Golo300 = {
-    email = "lanzingertm@gmail.com";
-    github = "Golo300";
-    githubId = 58785758;
-    name = "Tim Lanzinger";
-  };
   gonsolo = {
     email = "gonsolo@gmail.com";
     github = "gonsolo";
diff --git a/pkgs/by-name/st/stash/package.nix b/pkgs/by-name/st/stash/package.nix
index e9dcfcf0168a..566ebd51fa2f 100644
--- a/pkgs/by-name/st/stash/package.nix
+++ b/pkgs/by-name/st/stash/package.nix
@@ -131,7 +131,6 @@ buildGoModule (
       homepage = "https://stashapp.cc/";
       changelog = "https://github.com/stashapp/stash/blob/v${finalAttrs.version}/ui/v2.5/src/docs/en/Changelog/v${lib.versions.major finalAttrs.version}${lib.versions.minor finalAttrs.version}0.md";
       maintainers = with lib.maintainers; [
-        Golo300
         DrakeTDL
       ];
       platforms = [
