From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gradle_9: 9.2.1 -> 9.3.0
Date: Mon, 19 Jan 2026 23:45:58 +0000
Message-ID: <481792.patch.676610268e28@nixpkgs.nixlore.dev>
In-Reply-To: <481792@nixpkgs.nixlore.dev>
References: <481792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481792/commits/676610268e28b1ac322ddf45cd7bafb3fe44de33
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.gradle.org/9.3.0/release-notes.html
(cherry picked from commit 8280c62e694e91ed3ac47274aaa9325f4c69d483)
---
 pkgs/development/tools/build-managers/gradle/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
index 6f36a4722fad..d744d6b3c3f0 100644
--- a/pkgs/development/tools/build-managers/gradle/default.nix
+++ b/pkgs/development/tools/build-managers/gradle/default.nix
@@ -338,8 +338,8 @@ rec {
   # https://docs.gradle.org/current/userguide/compatibility.html
 
   gradle_9 = mkGradle {
-    version = "9.2.1";
-    hash = "sha256-cvRMn468sa9Dg49F7lxKqcVESJizRoqz9K97YHbFvD8=";
+    version = "9.3.0";
+    hash = "sha256-DVhfadoJH8Wyvs7Yd/6rVaMGTUO4odRq6weZawkV4OA=";
     defaultJava = jdk21;
   };
   gradle_8 = mkGradle {
