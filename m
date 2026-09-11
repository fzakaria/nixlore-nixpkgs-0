From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yubioath-flutter: 7.4.1 -> 7.4.2
Date: Fri, 11 Sep 2026 06:29:11 +0000
Message-ID: <562164.patch.dc457e1ad8e3@nixpkgs.nixlore.dev>
In-Reply-To: <562164@nixpkgs.nixlore.dev>
References: <562164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562164/commits/dc457e1ad8e32ee2ebd20acf5dcf6946fa97521c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yu/yubioath-flutter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yu/yubioath-flutter/package.nix b/pkgs/by-name/yu/yubioath-flutter/package.nix
index 5117fa42d205..d8ac241e99c7 100644
--- a/pkgs/by-name/yu/yubioath-flutter/package.nix
+++ b/pkgs/by-name/yu/yubioath-flutter/package.nix
@@ -16,13 +16,13 @@
 
 flutter344.buildFlutterApplication rec {
   pname = "yubioath-flutter";
-  version = "7.4.1";
+  version = "7.4.2";
 
   src = fetchFromGitHub {
     owner = "Yubico";
     repo = "yubioath-flutter";
     tag = version;
-    hash = "sha256-7863P463ZOtYcrCN9KLQIj2YOTmKH62PFap5Ja7m5Ig=";
+    hash = "sha256-TtMWXJTWjIGoU980j2taPXvJudQLUf1Lbin+DgdXTpM=";
   };
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
