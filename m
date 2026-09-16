From: =?utf-8?q?=C3=85smund?= <asmund.sl@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minecraft-server: 26.2 -> 26.3
Date: Wed, 16 Sep 2026 09:53:45 +0000
Message-ID: <563836.patch.d1d95e0a9d69@nixpkgs.nixlore.dev>
In-Reply-To: <563836@nixpkgs.nixlore.dev>
References: <563836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563836/commits/d1d95e0a9d69b7be8128cfb77d44cca8f46dfb85
X-GitHub-Login: asmund20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://www.minecraft.net/en-us/article/minecraft-java-edition-26-3
---
 pkgs/by-name/mi/minecraft-server/versions.json | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/mi/minecraft-server/versions.json b/pkgs/by-name/mi/minecraft-server/versions.json
index 192cef5383f4..5b67989dc6ac 100644
--- a/pkgs/by-name/mi/minecraft-server/versions.json
+++ b/pkgs/by-name/mi/minecraft-server/versions.json
@@ -1,4 +1,10 @@
 {
+  "26.3": {
+    "sha1": "33680f5f2ac32864d6d7cf5e56a705fdb3e05f4c",
+    "url": "https://piston-data.mojang.com/v1/objects/33680f5f2ac32864d6d7cf5e56a705fdb3e05f4c/server.jar",
+    "version": "26.3",
+    "javaVersion": 25
+  },
   "26.2": {
     "sha1": "823e2250d24b3ddac457a60c92a6a941943fcd6a",
     "url": "https://piston-data.mojang.com/v1/objects/823e2250d24b3ddac457a60c92a6a941943fcd6a/server.jar",
