From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] flutterPackages-source: mark broken for old version
Date: Wed, 20 Aug 2025 22:45:35 +0000
Message-ID: <435426.patch.4cf826e2e106@nixpkgs.nixlore.dev>
In-Reply-To: <435426@nixpkgs.nixlore.dev>
References: <435426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435426/commits/4cf826e2e1060e0c6cc96df7165340482535178d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/flutter/flutter.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
index fb7b3fa4a9cc..328be87053e8 100644
--- a/pkgs/development/compilers/flutter/flutter.nix
+++ b/pkgs/development/compilers/flutter/flutter.nix
@@ -190,6 +190,7 @@ let
     };
 
     meta = {
+      broken = (lib.versionOlder version "3.32") && useNixpkgsEngine;
       description = "Makes it easy and fast to build beautiful apps for mobile and beyond";
       longDescription = ''
         Flutter is Google's SDK for crafting beautiful,
