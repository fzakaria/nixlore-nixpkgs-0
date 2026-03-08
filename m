From: "Philipp" <philipphickisch@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] multiviewer-for-f1: 2.1.0 -> 2.6.0
Date: Sun, 08 Mar 2026 00:21:02 +0000
Message-ID: <497742.patch.0a381a939eee@nixpkgs.nixlore.dev>
In-Reply-To: <497742@nixpkgs.nixlore.dev>
References: <497742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497742/commits/0a381a939eee4e026cfed572ccf1907e0024e9cc
X-GitHub-Login: philipp-tty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                |  5 +++++
 pkgs/by-name/mu/multiviewer-for-f1/package.nix | 10 +++++-----
 2 files changed, 10 insertions(+), 5 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4f6e5d56d5c9..b59667ec4e01 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -20916,6 +20916,11 @@
     githubId = 9267430;
     name = "Philipp Mildenberger";
   };
+  philipp-tty = {
+    github = "philipp-tty";
+    githubId = 19515917;
+    name = "Philipp";
+  };
   philiptaron = {
     email = "philip.taron@gmail.com";
     github = "philiptaron";
diff --git a/pkgs/by-name/mu/multiviewer-for-f1/package.nix b/pkgs/by-name/mu/multiviewer-for-f1/package.nix
index ffc05433cd5b..27874dc676aa 100644
--- a/pkgs/by-name/mu/multiviewer-for-f1/package.nix
+++ b/pkgs/by-name/mu/multiviewer-for-f1/package.nix
@@ -31,15 +31,15 @@
   writeScript,
 }:
 let
-  id = "305607196";
+  id = "367699519";
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "multiviewer-for-f1";
-  version = "2.3.0";
+  version = "2.6.0";
 
   src = fetchurl {
-    url = "https://releases.multiviewer.dev/download/${id}/multiviewer_${finalAttrs.version}_amd64.deb";
-    hash = "sha256-Uc4db2o4XBV9eRNugxS6pA9Z5YhjY5QnEkwOICXmUwc=";
+    url = "https://releases.multiviewer.app/download/${id}/multiviewer_${finalAttrs.version}_amd64.deb";
+    hash = "sha256-tlDrPA1drM/rNtiXb1GZPzxkCwYi3I9Gkvr3tJ9YzcI=";
   };
 
   nativeBuildInputs = [
@@ -127,7 +127,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://multiviewer.app";
     downloadPage = "https://multiviewer.app/download";
     license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ babeuh ];
+    maintainers = with lib.maintainers; [ babeuh philipp-tty];
     platforms = [ "x86_64-linux" ];
     mainProgram = "multiviewer";
   };
