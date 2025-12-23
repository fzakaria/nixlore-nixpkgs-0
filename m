From: "botnk" <github-botnk@korz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ente-auth: 4.4.12 -> 4.4.15
Date: Tue, 23 Dec 2025 01:44:56 +0000
Message-ID: <473470.patch.3ee565fde76f@nixpkgs.nixlore.dev>
In-Reply-To: <473470@nixpkgs.nixlore.dev>
References: <473470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473470/commits/3ee565fde76fb124c5bf3168077a6062f2c4e5b4
X-GitHub-Login: botnk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ente-io/ente/releases/tag/auth-v4.4.15
---
 pkgs/by-name/en/ente-auth/package.nix       |  4 ++--
 pkgs/by-name/en/ente-auth/pubspec.lock.json | 10 ++++++++++
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/en/ente-auth/package.nix b/pkgs/by-name/en/ente-auth/package.nix
index da702d2a11eb..51d7f245cfa6 100644
--- a/pkgs/by-name/en/ente-auth/package.nix
+++ b/pkgs/by-name/en/ente-auth/package.nix
@@ -18,14 +18,14 @@ let
 in
 flutter332.buildFlutterApplication rec {
   pname = "ente-auth";
-  version = "4.4.12";
+  version = "4.4.15";
 
   src = fetchFromGitHub {
     owner = "ente-io";
     repo = "ente";
     sparseCheckout = [ "mobile" ];
     tag = "auth-v${version}";
-    hash = "sha256-1GJWGTzErV+wSkeAg3z0u7tBPFrq6hPc0fWniKT8w9M=";
+    hash = "sha256-Ql/R2CKuOLrbqjsRvHDWUyudpzCdGdynCCMWXbYquww=";
   };
 
   sourceRoot = "${src.name}/mobile/apps/auth";
diff --git a/pkgs/by-name/en/ente-auth/pubspec.lock.json b/pkgs/by-name/en/ente-auth/pubspec.lock.json
index 3238c7d01ca7..db50bc808b79 100644
--- a/pkgs/by-name/en/ente-auth/pubspec.lock.json
+++ b/pkgs/by-name/en/ente-auth/pubspec.lock.json
@@ -1275,6 +1275,16 @@
       "source": "hosted",
       "version": "6.9.5"
     },
+    "launcher_icon_switcher": {
+      "dependency": "direct main",
+      "description": {
+        "name": "launcher_icon_switcher",
+        "sha256": "a1e0778ed016107077f54f22b4987f322315de8d3df31a6ed494134f55c0ff41",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.0.2"
+    },
     "leak_tracker": {
       "dependency": "transitive",
       "description": {
