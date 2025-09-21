From: "Emmanuel Rosa" <emmanuelrosa@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bisq2: update from openjdk 23 to zulu 25
Date: Sun, 21 Sep 2025 18:23:03 +0000
Message-ID: <445024.patch.b9ee10b0525b@nixpkgs.nixlore.dev>
In-Reply-To: <445024@nixpkgs.nixlore.dev>
References: <445024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445024/commits/b9ee10b0525b88bf167a76a511458cc4acc50fc3
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bisq2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bisq2/package.nix b/pkgs/by-name/bi/bisq2/package.nix
index 54161dff3650..6e8e2073dc0c 100644
--- a/pkgs/by-name/bi/bisq2/package.nix
+++ b/pkgs/by-name/bi/bisq2/package.nix
@@ -6,7 +6,7 @@
   makeDesktopItem,
   copyDesktopItems,
   imagemagick,
-  jdk23,
+  zulu25,
   dpkg,
   writeShellScript,
   tor,
@@ -26,7 +26,7 @@
 let
   version = "2.1.7";
 
-  jdk = jdk23.override { enableJavaFX = true; };
+  jdk = zulu25.override { enableJavaFX = true; };
 
   bisq-launcher =
     args:
