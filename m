From: "Henry" <cootshk@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gradle_9: 9.1.0 -> 9.2.1
Date: Sun, 14 Dec 2025 05:17:30 +0000
Message-ID: <470624.patch.a33d3dba0238@nixpkgs.nixlore.dev>
In-Reply-To: <470624@nixpkgs.nixlore.dev>
References: <470624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470624/commits/a33d3dba0238f1120dfc78848240805d392216e6
X-GitHub-Login: cootshk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/gradle/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
index 309e3abe5792..c6b337734e08 100644
--- a/pkgs/development/tools/build-managers/gradle/default.nix
+++ b/pkgs/development/tools/build-managers/gradle/default.nix
@@ -364,8 +364,8 @@ rec {
   # https://docs.gradle.org/current/userguide/compatibility.html
 
   gradle_9 = mkGradle {
-    version = "9.1.0";
-    hash = "sha256-oX3dhaJran9d23H/iwX8UQTAICxuZHgkKXkMkzaGyAY=";
+    version = "9.2.1";
+    hash = "sha256-cvRMn468sa9Dg49F7lxKqcVESJizRoqz9K97YHbFvD8=";
     defaultJava = jdk21;
   };
   gradle_8 = mkGradle {
