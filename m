From: "Sean Gilligan" <sean@msgilligan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sparrow: bump to jdk24
Date: Mon, 25 Aug 2025 21:12:06 +0000
Message-ID: <436889.patch.1367dfd5b79a@nixpkgs.nixlore.dev>
In-Reply-To: <436889@nixpkgs.nixlore.dev>
References: <436889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436889/commits/1367dfd5b79ab3b4574c4521dd0d4196ceed202b
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jdk23 is unsupported, so sparrow should be run with jdk24.
---
 pkgs/by-name/sp/sparrow/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/sparrow/package.nix b/pkgs/by-name/sp/sparrow/package.nix
index bcdd75194d5c..14a3266374f6 100644
--- a/pkgs/by-name/sp/sparrow/package.nix
+++ b/pkgs/by-name/sp/sparrow/package.nix
@@ -7,7 +7,7 @@
   makeDesktopItem,
   copyDesktopItems,
   autoPatchelfHook,
-  jdk23,
+  jdk24,
   gtk3,
   gsettings-desktop-schemas,
   writeScript,
@@ -27,7 +27,7 @@ let
   pname = "sparrow";
   version = "2.2.3";
 
-  openjdk = jdk23.override { enableJavaFX = true; };
+  openjdk = jdk24.override { enableJavaFX = true; };
 
   sparrowArch =
     {
