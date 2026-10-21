From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop fuerbringer
Date: Wed, 21 Oct 2026 23:14:14 +0000
Message-ID: <577100.patch.0461cecc44e7@nixpkgs.nixlore.dev>
In-Reply-To: <577100@nixpkgs.nixlore.dev>
References: <577100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577100/commits/0461cecc44e7a7814001d17860daba52b167eedd
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2019, see https://github.com/NixOS/nixpkgs/issues/576595

Assisted-by: Claude Code (claude-opus-5-5)
---
 maintainers/maintainer-list.nix    | 6 ------
 pkgs/by-name/di/diskus/package.nix | 2 +-
 2 files changed, 1 insertion(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8b53c3f251ec..0dfdb37245db 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10100,12 +10100,6 @@
     github = "ftsimas";
     githubId = 47324723;
   };
-  fuerbringer = {
-    email = "severin@fuerbringer.info";
-    github = "fuerbringer";
-    githubId = 10528737;
-    name = "Severin Fürbringer";
-  };
   fufexan = {
     email = "fufexan@protonmail.com";
     github = "fufexan";
diff --git a/pkgs/by-name/di/diskus/package.nix b/pkgs/by-name/di/diskus/package.nix
index 4dc2ffc3183a..dd7d289208ce 100644
--- a/pkgs/by-name/di/diskus/package.nix
+++ b/pkgs/by-name/di/diskus/package.nix
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       asl20 # or
       mit
     ];
-    maintainers = [ lib.maintainers.fuerbringer ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
     longDescription = ''
       diskus is a very simple program that computes the total size of the
