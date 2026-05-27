From: "Aras14HD" <aras@aras14.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beeper: 4.2.808 -> 4.2.860
Date: Wed, 27 May 2026 11:25:48 +0000
Message-ID: <524813.patch.500095b5490d@nixpkgs.nixlore.dev>
In-Reply-To: <524813@nixpkgs.nixlore.dev>
References: <524813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524813/commits/500095b5490d2351f4052faa6f1a904a7c00c248
X-GitHub-Login: Aras14HD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beeper/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/be/beeper/package.nix b/pkgs/by-name/be/beeper/package.nix
index 506909de7980..82ee5277eb17 100644
--- a/pkgs/by-name/be/beeper/package.nix
+++ b/pkgs/by-name/be/beeper/package.nix
@@ -9,10 +9,10 @@
 }:
 let
   pname = "beeper";
-  version = "4.2.808";
+  version = "4.2.860";
   src = fetchurl {
     url = "https://beeper-desktop.download.beeper.com/builds/Beeper-${version}-x86_64.AppImage";
-    hash = "sha256-ql5WkKVgQiKIHkNKd805xFezsvoW+8dqXx6MzfsxceM=";
+    hash = "sha256-zTBPJCdKoIQVWSyVN88fysZYyaxlIYI0LfQJJYTaKn4=";
   };
   appimageContents = appimageTools.extract {
     inherit pname version src;
