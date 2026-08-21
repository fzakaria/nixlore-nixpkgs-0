From: "AlohaHenry" <aloha.henry.2018@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Revert "localsend: 1.17.0 -> 1.18.1"
Date: Fri, 21 Aug 2026 02:21:12 +0000
Message-ID: <554901.patch.29de5a30bbbb@nixpkgs.nixlore.dev>
In-Reply-To: <554901@nixpkgs.nixlore.dev>
References: <554901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554901/commits/29de5a30bbbbfbca389ff81e326b642cf2812631
X-GitHub-Login: AlohaHenrySCD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit f14109a7b00ab61a5bb493ccd0b74ce04b3966f3.
---
 pkgs/by-name/lo/localsend/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lo/localsend/package.nix b/pkgs/by-name/lo/localsend/package.nix
index 906911a2210e..e7337d1034a6 100644
--- a/pkgs/by-name/lo/localsend/package.nix
+++ b/pkgs/by-name/lo/localsend/package.nix
@@ -15,7 +15,7 @@
 
 let
   pname = "localsend";
-  version = "1.18.1";
+  version = "1.17.0";
 
   linux = flutter329.buildFlutterApplication rec {
     inherit pname version;
@@ -24,7 +24,7 @@ let
       owner = "localsend";
       repo = "localsend";
       tag = "v${version}";
-      hash = "sha256-uxMfO39U0cC7Svf8QL4WUJJowuwmTjChrZ4VOWcgb4E=";
+      hash = "sha256-1xMzlIcGEJ58laSM48bCKMxzHQ36eUHD5Mac0O1dnXk=";
     };
 
     sourceRoot = "${src.name}/app";
