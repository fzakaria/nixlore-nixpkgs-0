From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/regreet: replace deprecated package attrpath
Date: Thu, 07 Aug 2025 16:18:12 +0000
Message-ID: <431787.patch.c8dd37a4b095@nixpkgs.nixlore.dev>
In-Reply-To: <431787@nixpkgs.nixlore.dev>
References: <431787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431787/commits/c8dd37a4b095c636d2c646d7d295509973ae5b58
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A follow-up to #427540
---
 nixos/modules/programs/regreet.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/modules/programs/regreet.nix b/nixos/modules/programs/regreet.nix
index d3990a9fbf49..b48ba26c3270 100644
--- a/nixos/modules/programs/regreet.nix
+++ b/nixos/modules/programs/regreet.nix
@@ -26,10 +26,7 @@ in
       '';
     };
 
-    package = lib.mkPackageOption pkgs [
-      "greetd"
-      "regreet"
-    ] { };
+    package = lib.mkPackageOption pkgs "regreet" { };
 
     settings = lib.mkOption {
       type = settingsFormat.type;
