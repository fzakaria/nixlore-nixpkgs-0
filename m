From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] saber: 1.33.0 -> 1.33.2
Date: Sun, 19 Apr 2026 09:21:49 +0000
Message-ID: <511326.patch.4da785844bd9@nixpkgs.nixlore.dev>
In-Reply-To: <511326@nixpkgs.nixlore.dev>
References: <511326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511326/commits/4da785844bd90e816f0d3b5db50702f9921a2306
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/saber/package.nix       |  4 ++--
 pkgs/by-name/sa/saber/pubspec.lock.json | 10 ----------
 2 files changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/sa/saber/package.nix b/pkgs/by-name/sa/saber/package.nix
index 3b652bd92ead..fa001f43dfad 100644
--- a/pkgs/by-name/sa/saber/package.nix
+++ b/pkgs/by-name/sa/saber/package.nix
@@ -24,13 +24,13 @@ let
     ln -s ${zlib}/lib $out/lib
   '';
 
-  version = "1.33.0";
+  version = "1.33.2";
 
   src = fetchFromGitHub {
     owner = "saber-notes";
     repo = "saber";
     tag = "v${version}";
-    hash = "sha256-b4njSoL/l5AdFw4MlxyAferIGV7KdwbY6hQPW2A/RGE=";
+    hash = "sha256-eQblz5gUJDTnRLBtFz+O9oTa6JSFtjviJ9QjferDizs=";
   };
 in
 flutter341.buildFlutterApplication {
diff --git a/pkgs/by-name/sa/saber/pubspec.lock.json b/pkgs/by-name/sa/saber/pubspec.lock.json
index f1988e6c296c..198f79ff56ab 100644
--- a/pkgs/by-name/sa/saber/pubspec.lock.json
+++ b/pkgs/by-name/sa/saber/pubspec.lock.json
@@ -2050,16 +2050,6 @@
       "source": "hosted",
       "version": "2.4.1"
     },
-    "simplytranslate": {
-      "dependency": "direct dev",
-      "description": {
-        "name": "simplytranslate",
-        "sha256": "3137b221b088c589cd68d26192d753a3a6fe314b83d95fc9c96cd0a40b270772",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.2.2"
-    },
     "sky_engine": {
       "dependency": "transitive",
       "description": "flutter",
