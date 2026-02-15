From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mangayomi: 0.8.0 -> 0.8.2
Date: Sun, 15 Feb 2026 20:51:37 +0000
Message-ID: <490824.patch.39f88c3e1a28@nixpkgs.nixlore.dev>
In-Reply-To: <490824@nixpkgs.nixlore.dev>
References: <490824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490824/commits/39f88c3e1a28d8fd2e7852798cf4ea1c7506c3e4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mangayomi/git-hashes.json   | 16 ++++----
 pkgs/by-name/ma/mangayomi/package.nix       |  4 +-
 pkgs/by-name/ma/mangayomi/pubspec.lock.json | 42 ++++++++++-----------
 3 files changed, 31 insertions(+), 31 deletions(-)

diff --git a/pkgs/by-name/ma/mangayomi/git-hashes.json b/pkgs/by-name/ma/mangayomi/git-hashes.json
index 4f8e0235a1af..5e8be0d40104 100644
--- a/pkgs/by-name/ma/mangayomi/git-hashes.json
+++ b/pkgs/by-name/ma/mangayomi/git-hashes.json
@@ -6,12 +6,12 @@
   "flutter_web_auth_2": "sha256-3aci73SP8eXg6++IQTQoyS+erUUuSiuXymvR32sxHFw=",
   "isar_community_generator": "sha256-4M5nmNvWGJK5CdK4oMrhFjOTdcGg5wo15zDruVEa97k=",
   "m_extension_server": "sha256-gIfUhR51sYHAZ7q54sFiunj+Z9iDT/mHynIkKYK/u9Q=",
-  "media_kit": "sha256-rJeZ/40TfiOTdjpWJNlDUZySmD7v1KLSgq+O8ZsFtjo=",
-  "media_kit_libs_android_video": "sha256-rJeZ/40TfiOTdjpWJNlDUZySmD7v1KLSgq+O8ZsFtjo=",
-  "media_kit_libs_ios_video": "sha256-rJeZ/40TfiOTdjpWJNlDUZySmD7v1KLSgq+O8ZsFtjo=",
-  "media_kit_libs_linux": "sha256-rJeZ/40TfiOTdjpWJNlDUZySmD7v1KLSgq+O8ZsFtjo=",
-  "media_kit_libs_macos_video": "sha256-rJeZ/40TfiOTdjpWJNlDUZySmD7v1KLSgq+O8ZsFtjo=",
-  "media_kit_libs_video": "sha256-rJeZ/40TfiOTdjpWJNlDUZySmD7v1KLSgq+O8ZsFtjo=",
-  "media_kit_libs_windows_video": "sha256-rJeZ/40TfiOTdjpWJNlDUZySmD7v1KLSgq+O8ZsFtjo=",
-  "media_kit_video": "sha256-rJeZ/40TfiOTdjpWJNlDUZySmD7v1KLSgq+O8ZsFtjo="
+  "media_kit": "sha256-YLMdwh9ch1C34X4McZd92WUo7lISwvK08zSGnVmZCeE=",
+  "media_kit_libs_android_video": "sha256-YLMdwh9ch1C34X4McZd92WUo7lISwvK08zSGnVmZCeE=",
+  "media_kit_libs_ios_video": "sha256-YLMdwh9ch1C34X4McZd92WUo7lISwvK08zSGnVmZCeE=",
+  "media_kit_libs_linux": "sha256-YLMdwh9ch1C34X4McZd92WUo7lISwvK08zSGnVmZCeE=",
+  "media_kit_libs_macos_video": "sha256-YLMdwh9ch1C34X4McZd92WUo7lISwvK08zSGnVmZCeE=",
+  "media_kit_libs_video": "sha256-YLMdwh9ch1C34X4McZd92WUo7lISwvK08zSGnVmZCeE=",
+  "media_kit_libs_windows_video": "sha256-YLMdwh9ch1C34X4McZd92WUo7lISwvK08zSGnVmZCeE=",
+  "media_kit_video": "sha256-YLMdwh9ch1C34X4McZd92WUo7lISwvK08zSGnVmZCeE="
 }
diff --git a/pkgs/by-name/ma/mangayomi/package.nix b/pkgs/by-name/ma/mangayomi/package.nix
index ce021a27f0c2..bc43ba33ff58 100644
--- a/pkgs/by-name/ma/mangayomi/package.nix
+++ b/pkgs/by-name/ma/mangayomi/package.nix
@@ -14,13 +14,13 @@
 
 let
   pname = "mangayomi";
-  version = "0.8.0";
+  version = "0.8.2";
 
   src = fetchFromGitHub {
     owner = "kodjodevf";
     repo = "mangayomi";
     tag = "v${version}";
-    hash = "sha256-xdspJrqlTj+D5S69Y2dLcAZ0wfyTbpNytC8mY1fXnqo=";
+    hash = "sha256-Afb0e3eFVhlkYNq9z5OwDlk/3e453exDMz2MdjMGfH4=";
   };
 
   metaCommon = {
diff --git a/pkgs/by-name/ma/mangayomi/pubspec.lock.json b/pkgs/by-name/ma/mangayomi/pubspec.lock.json
index bd353b908f2a..9b593b65707c 100644
--- a/pkgs/by-name/ma/mangayomi/pubspec.lock.json
+++ b/pkgs/by-name/ma/mangayomi/pubspec.lock.json
@@ -1306,8 +1306,8 @@
       "description": {
         "path": "media_kit",
         "ref": "HEAD",
-        "resolved-ref": "f5796d287b642548e7e703bbc592f01dd7b1befe",
-        "url": "https://github.com/kodjodevf/media-kit.git"
+        "resolved-ref": "1a77e57ae35c225dd9d771e212efc96a6779a36d",
+        "url": "https://github.com/Schnitzel5/media-kit.git"
       },
       "source": "git",
       "version": "1.2.2"
@@ -1316,9 +1316,9 @@
       "dependency": "transitive",
       "description": {
         "path": "libs/android/media_kit_libs_android_video",
-        "ref": "f5796d287b642548e7e703bbc592f01dd7b1befe",
-        "resolved-ref": "f5796d287b642548e7e703bbc592f01dd7b1befe",
-        "url": "https://github.com/kodjodevf/media-kit.git"
+        "ref": "1a77e57ae35c225dd9d771e212efc96a6779a36d",
+        "resolved-ref": "1a77e57ae35c225dd9d771e212efc96a6779a36d",
+        "url": "https://github.com/Schnitzel5/media-kit.git"
       },
       "source": "git",
       "version": "1.3.8"
@@ -1327,9 +1327,9 @@
       "dependency": "transitive",
       "description": {
         "path": "libs/ios/media_kit_libs_ios_video",
-        "ref": "f5796d287b642548e7e703bbc592f01dd7b1befe",
-        "resolved-ref": "f5796d287b642548e7e703bbc592f01dd7b1befe",
-        "url": "https://github.com/kodjodevf/media-kit.git"
+        "ref": "1a77e57ae35c225dd9d771e212efc96a6779a36d",
+        "resolved-ref": "1a77e57ae35c225dd9d771e212efc96a6779a36d",
+        "url": "https://github.com/Schnitzel5/media-kit.git"
       },
       "source": "git",
       "version": "1.1.4"
@@ -1338,9 +1338,9 @@
       "dependency": "transitive",
       "description": {
         "path": "libs/linux/media_kit_libs_linux",
-        "ref": "f5796d287b642548e7e703bbc592f01dd7b1befe",
-        "resolved-ref": "f5796d287b642548e7e703bbc592f01dd7b1befe",
-        "url": "https://github.com/kodjodevf/media-kit.git"
+        "ref": "1a77e57ae35c225dd9d771e212efc96a6779a36d",
+        "resolved-ref": "1a77e57ae35c225dd9d771e212efc96a6779a36d",
+        "url": "https://github.com/Schnitzel5/media-kit.git"
       },
       "source": "git",
       "version": "1.2.1"
@@ -1349,9 +1349,9 @@
       "dependency": "transitive",
       "description": {
         "path": "libs/macos/media_kit_libs_macos_video",
-        "ref": "f5796d287b642548e7e703bbc592f01dd7b1befe",
-        "resolved-ref": "f5796d287b642548e7e703bbc592f01dd7b1befe",
-        "url": "https://github.com/kodjodevf/media-kit.git"
+        "ref": "1a77e57ae35c225dd9d771e212efc96a6779a36d",
+        "resolved-ref": "1a77e57ae35c225dd9d771e212efc96a6779a36d",
+        "url": "https://github.com/Schnitzel5/media-kit.git"
       },
       "source": "git",
       "version": "1.1.4"
@@ -1361,8 +1361,8 @@
       "description": {
         "path": "libs/universal/media_kit_libs_video",
         "ref": "HEAD",
-        "resolved-ref": "f5796d287b642548e7e703bbc592f01dd7b1befe",
-        "url": "https://github.com/kodjodevf/media-kit.git"
+        "resolved-ref": "1a77e57ae35c225dd9d771e212efc96a6779a36d",
+        "url": "https://github.com/Schnitzel5/media-kit.git"
       },
       "source": "git",
       "version": "1.0.7"
@@ -1371,9 +1371,9 @@
       "dependency": "transitive",
       "description": {
         "path": "libs/windows/media_kit_libs_windows_video",
-        "ref": "f5796d287b642548e7e703bbc592f01dd7b1befe",
-        "resolved-ref": "f5796d287b642548e7e703bbc592f01dd7b1befe",
-        "url": "https://github.com/kodjodevf/media-kit.git"
+        "ref": "1a77e57ae35c225dd9d771e212efc96a6779a36d",
+        "resolved-ref": "1a77e57ae35c225dd9d771e212efc96a6779a36d",
+        "url": "https://github.com/Schnitzel5/media-kit.git"
       },
       "source": "git",
       "version": "1.0.11"
@@ -1383,8 +1383,8 @@
       "description": {
         "path": "media_kit_video",
         "ref": "HEAD",
-        "resolved-ref": "f5796d287b642548e7e703bbc592f01dd7b1befe",
-        "url": "https://github.com/kodjodevf/media-kit.git"
+        "resolved-ref": "1a77e57ae35c225dd9d771e212efc96a6779a36d",
+        "url": "https://github.com/Schnitzel5/media-kit.git"
       },
       "source": "git",
       "version": "2.0.0"
