From: "sudoforge" <no-reply@sudoforge.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove sudoforge
Date: Fri, 01 May 2026 23:04:15 +0000
Message-ID: <515653.patch.8fa59fc99bb3@nixpkgs.nixlore.dev>
In-Reply-To: <515653@nixpkgs.nixlore.dev>
References: <515653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515653/commits/8fa59fc99bb30da2c6f1660b869b10492fd8b26e
X-GitHub-Login: sudoforge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sudoforge is leaving github, and as such, is submitting a change to
redact their username from the maintainers list.
---
 maintainers/maintainer-list.nix               | 6 ------
 pkgs/by-name/gi/git-bug-migration/package.nix | 1 -
 pkgs/by-name/gi/git-bug/package.nix           | 1 -
 3 files changed, 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b072a318e2b1..17ec4577d6e7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -26341,12 +26341,6 @@
     githubId = 90754995;
     name = "sudo-mac";
   };
-  sudoforge = {
-    github = "sudoforge";
-    githubId = 3893293;
-    name = "sudoforge";
-    keys = [ { fingerprint = "7EBCE51F278D30AE1C34036341BF61468C327D5A"; } ];
-  };
   sudosubin = {
     email = "sudosubin@gmail.com";
     github = "sudosubin";
diff --git a/pkgs/by-name/gi/git-bug-migration/package.nix b/pkgs/by-name/gi/git-bug-migration/package.nix
index cbc9a0288347..62d838767ffc 100644
--- a/pkgs/by-name/gi/git-bug-migration/package.nix
+++ b/pkgs/by-name/gi/git-bug-migration/package.nix
@@ -36,7 +36,6 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       DeeUnderscore
-      sudoforge
     ];
     mainProgram = "git-bug-migration";
   };
diff --git a/pkgs/by-name/gi/git-bug/package.nix b/pkgs/by-name/gi/git-bug/package.nix
index 0f7fa1834cd0..dc9051dc0c64 100644
--- a/pkgs/by-name/gi/git-bug/package.nix
+++ b/pkgs/by-name/gi/git-bug/package.nix
@@ -67,7 +67,6 @@ buildGoModule (finalAttrs: {
     maintainers = with lib.maintainers; [
       royneary
       DeeUnderscore
-      sudoforge
     ];
     mainProgram = "git-bug";
   };
