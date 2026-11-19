From: "Leonard Sheng Sheng Lee" <leonard.sheng.sheng.lee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] temurin-bin-17: update for java4shell
Date: Thu, 19 Nov 2026 21:17:33 +0000
Message-ID: <590606.patch.76abeeae0452@nixpkgs.nixlore.dev>
In-Reply-To: <590606@nixpkgs.nixlore.dev>
References: <590606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590606/commits/76abeeae0452b99a7deafcc039361d65b188deb1
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pin published Temurin 17.0.21.1 binaries and preserve the fourth version
component in generated metadata.

https://adoptium.net/news/2026/11/temurin-november-2026-cspu-java4shell/

Assisted-by: OpenAI Codex ([GPT-6.2 Sol](https://models.dev/models/openai/gpt-6.2-sol/))
Signed-off-by: Leonard Sheng Sheng Lee <leonard.sheng.sheng.lee@gmail.com>
(cherry picked from commit 811dd13bc61cbd5d50b6141ac675593ec1c282f5)
---
 .../compilers/temurin-bin/sources.json           | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/temurin-bin/sources.json b/pkgs/development/compilers/temurin-bin/sources.json
index 9be23e2e5a6a..e5e36df8e13b 100644
--- a/pkgs/development/compilers/temurin-bin/sources.json
+++ b/pkgs/development/compilers/temurin-bin/sources.json
@@ -200,10 +200,10 @@
           },
           "vmType": "hotspot",
           "x86_64": {
-            "build": "10",
-            "sha256": "d8afc263758141a66e0e3aafc321e783f7016696f4eaea067d340a269037d331",
-            "url": "https://github.com/adoptium/temurin17-binaries/releases/download/jdk-17.0.19%2B10/OpenJDK17U-jdk_x64_linux_hotspot_17.0.19_10.tar.gz",
-            "version": "17.0.19"
+            "build": "2",
+            "sha256": "0b0ac5eab6db6abaec68c9913bcddb31321e5da411c45073d520d9c125e6f7b4",
+            "url": "https://github.com/adoptium/temurin17-binaries/releases/download/jdk-17.0.21.1%2B2/OpenJDK17U-jdk_x64_linux_hotspot_17.0.21.1_2.tar.gz",
+            "version": "17.0.21.1"
           }
         },
         "openjdk21": {
@@ -366,10 +366,10 @@
           },
           "vmType": "hotspot",
           "x86_64": {
-            "build": "10",
-            "sha256": "adb5a2364baa51de1ef91bb9911f5a61d24b045fe1d6647cb8050272a3a8ee75",
-            "url": "https://github.com/adoptium/temurin17-binaries/releases/download/jdk-17.0.19%2B10/OpenJDK17U-jre_x64_linux_hotspot_17.0.19_10.tar.gz",
-            "version": "17.0.19"
+            "build": "2",
+            "sha256": "5a092a0bc21de4c3d855480edd7945be9cfe157b38cdb84dac280511893bb009",
+            "url": "https://github.com/adoptium/temurin17-binaries/releases/download/jdk-17.0.21.1%2B2/OpenJDK17U-jre_x64_linux_hotspot_17.0.21.1_2.tar.gz",
+            "version": "17.0.21.1"
           }
         },
         "openjdk21": {
