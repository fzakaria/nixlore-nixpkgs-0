From: "Henry" <cootshk@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gradle_9: 9.1.0 -> 9.2.1
Date: Sun, 18 Jan 2026 19:37:14 +0000
Message-ID: <481405.patch.e62455f52097@nixpkgs.nixlore.dev>
In-Reply-To: <481405@nixpkgs.nixlore.dev>
References: <481405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481405/commits/e62455f520970e26ff736e9c3513ec56bcb8a7e8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a33d3dba0238f1120dfc78848240805d392216e6)
---
 pkgs/development/tools/build-managers/gradle/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
index b8c0bf1beae1..6f36a4722fad 100644
--- a/pkgs/development/tools/build-managers/gradle/default.nix
+++ b/pkgs/development/tools/build-managers/gradle/default.nix
@@ -338,8 +338,8 @@ rec {
   # https://docs.gradle.org/current/userguide/compatibility.html
 
   gradle_9 = mkGradle {
-    version = "9.1.0";
-    hash = "sha256-oX3dhaJran9d23H/iwX8UQTAICxuZHgkKXkMkzaGyAY=";
+    version = "9.2.1";
+    hash = "sha256-cvRMn468sa9Dg49F7lxKqcVESJizRoqz9K97YHbFvD8=";
     defaultJava = jdk21;
   };
   gradle_8 = mkGradle {
