From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] finamp: 1.0.2 -> 1.0.3
Date: Mon, 16 Nov 2026 14:53:18 +0000
Message-ID: <589054.patch.8b7c6d1ed81b@nixpkgs.nixlore.dev>
In-Reply-To: <589054@nixpkgs.nixlore.dev>
References: <589054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589054/commits/8b7c6d1ed81b344884085df22b4e03a4324b4ec4
X-GitHub-Login: isomarcte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/finamp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/finamp/package.nix b/pkgs/by-name/fi/finamp/package.nix
index b769e2ce2d20..f51338da775c 100644
--- a/pkgs/by-name/fi/finamp/package.nix
+++ b/pkgs/by-name/fi/finamp/package.nix
@@ -15,7 +15,7 @@
   dart,
 }:
 let
-  version = "1.0.2";
+  version = "1.0.3";
 in
 flutter347.buildFlutterApplication {
   inherit version;
@@ -24,7 +24,7 @@ flutter347.buildFlutterApplication {
     owner = "finamp-app";
     repo = "finamp";
     rev = version;
-    hash = "sha256-OWV6t9rgtu5ioku0mMxRVCvGP3jKU9UGKFwfd7Lv3HM=";
+    hash = "sha256-j/u4TaYmlqMG9DwFbcE6ebxWp2omYaWn56qJ509eEew=";
   };
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
