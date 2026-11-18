From: "Stefano Ponzi" <CharliePrm88@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] jetbrains: removed gytis-ivaskevicius as him requested in #589854
Date: Wed, 18 Nov 2026 09:41:41 +0000
Message-ID: <589854.patch.6832c77e74f7@nixpkgs.nixlore.dev>
In-Reply-To: <589854@nixpkgs.nixlore.dev>
References: <589854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589854/commits/6832c77e74f7d93e00597182ea5c3a4df2fa37e4
X-GitHub-Login: CharliePrm88
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intellij-idea-oss/package.nix | 1 -
 pkgs/by-name/in/intellij-idea/package.nix     | 1 -
 2 files changed, 2 deletions(-)

diff --git a/pkgs/by-name/in/intellij-idea-oss/package.nix b/pkgs/by-name/in/intellij-idea-oss/package.nix
index cc4d98d4c419..a59d3a33bd9f 100644
--- a/pkgs/by-name/in/intellij-idea-oss/package.nix
+++ b/pkgs/by-name/in/intellij-idea-oss/package.nix
@@ -50,7 +50,6 @@ jetbrains.mkJetBrainsProduct {
     '';
     maintainers = with lib.maintainers; [
       charlieprm88
-      gytis-ivaskevicius
       tymscar
     ];
     teams = [ lib.teams.jetbrains ];
diff --git a/pkgs/by-name/in/intellij-idea/package.nix b/pkgs/by-name/in/intellij-idea/package.nix
index 86bf2ab26093..85b715ccaa31 100644
--- a/pkgs/by-name/in/intellij-idea/package.nix
+++ b/pkgs/by-name/in/intellij-idea/package.nix
@@ -58,7 +58,6 @@ jetbrains.mkJetBrainsProduct {
     '';
     maintainers = with lib.maintainers; [
       charlieprm88
-      gytis-ivaskevicius
       tymscar
     ];
     teams = [ lib.teams.jetbrains ];
