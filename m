From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beeper: 4.1.1 -> 4.1.36
Date: Wed, 30 Jul 2025 12:02:00 +0000
Message-ID: <429583.patch.d5b14a1e6f9a@nixpkgs.nixlore.dev>
In-Reply-To: <429583@nixpkgs.nixlore.dev>
References: <429583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429583/commits/d5b14a1e6f9a51546b9e176ebd6e58a15da5070f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beeper/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/be/beeper/package.nix b/pkgs/by-name/be/beeper/package.nix
index ee5121f8abef..cce38a375869 100644
--- a/pkgs/by-name/be/beeper/package.nix
+++ b/pkgs/by-name/be/beeper/package.nix
@@ -9,10 +9,10 @@
 }:
 let
   pname = "beeper";
-  version = "4.1.1";
+  version = "4.1.36";
   src = fetchurl {
     url = "https://beeper-desktop.download.beeper.com/builds/Beeper-${version}.AppImage";
-    hash = "sha256-uTPprGSOi2LlxzrHRtL2KSMPR4bOmQbV8g0Fm19T0n0=";
+    hash = "sha256-Lw4bGsAQKMLkHx/vNUyNQi0JFBevaJKfNEuf9UbqBQI=";
   };
   appimageContents = appimageTools.extract {
     inherit pname version src;
