From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] jetbrains.goland: 2026.2.2.1 -> 2026.2.4
Date: Sat, 31 Oct 2026 12:08:36 +0000
Message-ID: <581386.patch.ed6f0167a84c@nixpkgs.nixlore.dev>
In-Reply-To: <581386@nixpkgs.nixlore.dev>
References: <581386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581386/commits/ed6f0167a84c643f40af33d73c5a7f48008783e9
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: Different versions and package structure on master
---
 .../editors/jetbrains/ides/goland.nix         | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/ides/goland.nix b/pkgs/applications/editors/jetbrains/ides/goland.nix
index 86c31adfa3f6..1bd7dc2f2682 100644
--- a/pkgs/applications/editors/jetbrains/ides/goland.nix
+++ b/pkgs/applications/editors/jetbrains/ides/goland.nix
@@ -12,20 +12,20 @@ let
   # update-script-start: urls
   urls = {
     x86_64-linux = {
-      url = "https://download.jetbrains.com/go/goland-2026.2.2.1.tar.gz";
-      hash = "sha256-ENJ699YXT798jpTQQVpFwTvlhvXbQlwQMQxE3zXxVHE=";
+      url = "https://download.jetbrains.com/go/goland-2026.2.4.tar.gz";
+      hash = "sha256-LZ7ZZrYwxGQEYgnwVxctLI260PGIc4oNRlyWDa6rgU0=";
     };
     aarch64-linux = {
-      url = "https://download.jetbrains.com/go/goland-2026.2.2.1-aarch64.tar.gz";
-      hash = "sha256-JxQLaXRb5nOKWQ/ZrpBoDotiauahIZy+VuuqZnxYfy0=";
+      url = "https://download.jetbrains.com/go/goland-2026.2.4-aarch64.tar.gz";
+      hash = "sha256-N0g/RqQa3TtfMZzBCStZEsT0A24/qJ2M/vO+kJoX/2Y=";
     };
     x86_64-darwin = {
-      url = "https://download.jetbrains.com/go/goland-2026.1.4.dmg";
-      hash = "sha256-RbvcLpLVyeL4B1DJ2/9Ub/6Cz6fJGXMPCHsJ705GsAo=";
+      url = "https://download.jetbrains.com/go/goland-2026.2.4.dmg";
+      hash = "sha256-5KJsKZ/KsoQ6LMwyNwX/1cGdxxliwOjbmSxzllG44kM=";
     };
     aarch64-darwin = {
-      url = "https://download.jetbrains.com/go/goland-2026.2.2.1-aarch64.dmg";
-      hash = "sha256-xTTNC4J1rRHtR+wZkZsDQX1x+BdYbhHb6ehOh/ToCMY=";
+      url = "https://download.jetbrains.com/go/goland-2026.2.4-aarch64.dmg";
+      hash = "sha256-ujfGHkY392etAdf4jsqfj4eBOOIBW00vF4ZAZRlkqzM=";
     };
   };
   # update-script-end: urls
@@ -39,8 +39,8 @@ in
   product = "Goland";
 
   # update-script-start: version
-  version = "2026.2.2.1";
-  buildNumber = "262.10315.160";
+  version = "2026.2.4";
+  buildNumber = "262.11879.101";
   # update-script-end: version
 
   src = fetchurl (urls.${system} or (throw "Unsupported system: ${system}"));
