From: "Stefano Ponzi" <CharliePrm88@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] jetbrains: add charlieprm88 as maintainer
Date: Wed, 18 Nov 2026 09:41:40 +0000
Message-ID: <589854.patch.2ec54314e7d1@nixpkgs.nixlore.dev>
In-Reply-To: <589854@nixpkgs.nixlore.dev>
References: <589854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589854/commits/2ec54314e7d12616e6038d67f70744e559e58bc7
X-GitHub-Login: CharliePrm88
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intellij-idea-oss/package.nix | 1 +
 pkgs/by-name/in/intellij-idea/package.nix     | 1 +
 pkgs/by-name/ru/rust-rover/package.nix        | 4 +++-
 3 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/intellij-idea-oss/package.nix b/pkgs/by-name/in/intellij-idea-oss/package.nix
index c86b1c9f6b9a..cc4d98d4c419 100644
--- a/pkgs/by-name/in/intellij-idea-oss/package.nix
+++ b/pkgs/by-name/in/intellij-idea-oss/package.nix
@@ -49,6 +49,7 @@ jetbrains.mkJetBrainsProduct {
       Also known as IntelliJ.
     '';
     maintainers = with lib.maintainers; [
+      charlieprm88
       gytis-ivaskevicius
       tymscar
     ];
diff --git a/pkgs/by-name/in/intellij-idea/package.nix b/pkgs/by-name/in/intellij-idea/package.nix
index 1aa174138f8c..86bf2ab26093 100644
--- a/pkgs/by-name/in/intellij-idea/package.nix
+++ b/pkgs/by-name/in/intellij-idea/package.nix
@@ -57,6 +57,7 @@ jetbrains.mkJetBrainsProduct {
       Also known as IntelliJ.
     '';
     maintainers = with lib.maintainers; [
+      charlieprm88
       gytis-ivaskevicius
       tymscar
     ];
diff --git a/pkgs/by-name/ru/rust-rover/package.nix b/pkgs/by-name/ru/rust-rover/package.nix
index 00bb252628ee..4281fe6896a4 100644
--- a/pkgs/by-name/ru/rust-rover/package.nix
+++ b/pkgs/by-name/ru/rust-rover/package.nix
@@ -59,7 +59,9 @@ jetbrains.mkJetBrainsProduct {
     homepage = "https://www.jetbrains.com/rust/";
     description = "Rust IDE from JetBrains";
     longDescription = "Rust IDE from JetBrains";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      charlieprm88
+    ];
     teams = [ lib.teams.jetbrains ];
     license = lib.licenses.unfree;
     sourceProvenance =
