From: "Chris Hofstaedtler" <chris@hofstaedtler.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typora: 1.14.9 -> 1.14.15
Date: Fri, 13 Nov 2026 18:16:16 +0000
Message-ID: <587789.patch.ec8a9818dcc1@nixpkgs.nixlore.dev>
In-Reply-To: <587789@nixpkgs.nixlore.dev>
References: <587789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587789/commits/ec8a9818dcc1c1493b73114f168b081f0dfb3d5e
X-GitHub-Login: zeha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://typora.io/releases/all
---
 pkgs/by-name/ty/typora/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ty/typora/package.nix b/pkgs/by-name/ty/typora/package.nix
index e9a9996ebc35..03974d71587d 100644
--- a/pkgs/by-name/ty/typora/package.nix
+++ b/pkgs/by-name/ty/typora/package.nix
@@ -20,7 +20,7 @@
 
 let
   pname = "typora";
-  version = "1.14.9";
+  version = "1.14.15";
 
   passthru = {
     sources = {
@@ -43,7 +43,7 @@ let
           "https://download.typora.io/mac/Typora-${version}.dmg"
           "https://downloads.typoraio.cn/mac/Typora-${version}.dmg"
         ];
-        hash = "sha256-QAJrZ1vIESSk8RLoYBvwxHzEtbfwXlK/rxTFzo+F/7U=";
+        hash = "sha256-bzdu+aYfBkcGUNJMLmR4lHqaXcTjD+ZBriZrBr2JJFE=";
       };
     };
     updateScript = ./update.sh;
