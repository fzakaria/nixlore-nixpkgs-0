From: "cizordj" <32869222+cizordj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainer: remove cizordj
Date: Wed, 09 Dec 2026 23:42:15 +0000
Message-ID: <600099.patch.a9fc5df06fcd@nixpkgs.nixlore.dev>
In-Reply-To: <600099@nixpkgs.nixlore.dev>
References: <600099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600099/commits/a9fc5df06fcda8bc9e345cc0e28fb00468c9f93d
X-GitHub-Login: cizordj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix          | 5 -----
 pkgs/by-name/so/sonarlint-ls/package.nix | 1 -
 2 files changed, 6 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 915e13a726ef..bf37b31cd487 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5548,11 +5548,6 @@
     githubId = 114656678;
     name = "Gabriel Hosquet";
   };
-  cizordj = {
-    github = "cizordj";
-    githubId = 32869222;
-    name = "Cézar Augusto";
-  };
   cizra = {
     email = "todurov+nix@gmail.com";
     github = "cizra";
diff --git a/pkgs/by-name/so/sonarlint-ls/package.nix b/pkgs/by-name/so/sonarlint-ls/package.nix
index 0f31578d6a5d..cd834722a6d6 100644
--- a/pkgs/by-name/so/sonarlint-ls/package.nix
+++ b/pkgs/by-name/so/sonarlint-ls/package.nix
@@ -107,7 +107,6 @@ maven.buildMavenPackage rec {
     license = lib.licenses.lgpl3;
     maintainers = with lib.maintainers; [
       tricktron
-      cizordj
     ];
   };
 }
