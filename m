From: =?utf-8?q?=C3=85smund_Olai_Sand-Larsen?= <asmund.sl@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minecraft-server: 26.3 -> 26.4
Date: Thu, 10 Dec 2026 15:08:43 +0000
Message-ID: <600369.patch.a8ea1a0dc99b@nixpkgs.nixlore.dev>
In-Reply-To: <600369@nixpkgs.nixlore.dev>
References: <600369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600369/commits/a8ea1a0dc99b68941fb6a821f8ed92b8d4ba3748
X-GitHub-Login: asmund20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://www.minecraft.net/en-us/article/minecraft-java-edition-26-4
---
 pkgs/by-name/mi/minecraft-server/versions.json | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/mi/minecraft-server/versions.json b/pkgs/by-name/mi/minecraft-server/versions.json
index 5b67989dc6ac..13364bda5ff8 100644
--- a/pkgs/by-name/mi/minecraft-server/versions.json
+++ b/pkgs/by-name/mi/minecraft-server/versions.json
@@ -1,4 +1,10 @@
 {
+  "26.4": {
+    "sha1": "61082a6d523bb729ae1e775a0c3c74bdee576c27",
+    "url": "https://piston-data.mojang.com/v1/objects/61082a6d523bb729ae1e775a0c3c74bdee576c27/server.jar",
+    "version": "26.4",
+    "javaVersion": 25
+  },
   "26.3": {
     "sha1": "33680f5f2ac32864d6d7cf5e56a705fdb3e05f4c",
     "url": "https://piston-data.mojang.com/v1/objects/33680f5f2ac32864d6d7cf5e56a705fdb3e05f4c/server.jar",
