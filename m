From: "suorcd" <github@bobot.lol>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] angie: 1.12.2 -> 1.12.3
Date: Tue, 13 Oct 2026 18:04:32 +0000
Message-ID: <573705.patch.00c642b2d68e@nixpkgs.nixlore.dev>
In-Reply-To: <573705@nixpkgs.nixlore.dev>
References: <573705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573705/commits/00c642b2d68e1bfd33755abb4fe1ec41fc0aad05
X-GitHub-Login: suorcd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Hermes Agent (deepseek-flash)
---
 pkgs/servers/http/angie/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/angie/default.nix b/pkgs/servers/http/angie/default.nix
index 26fdcd220def..61c16f38b693 100644
--- a/pkgs/servers/http/angie/default.nix
+++ b/pkgs/servers/http/angie/default.nix
@@ -9,11 +9,11 @@
 
 callPackage ../nginx/generic.nix args rec {
   pname = "angie";
-  version = "1.12.2";
+  version = "1.12.3";
 
   src = fetchurl {
     url = "https://download.angie.software/files/angie-${version}.tar.gz";
-    hash = "sha256-TwpRsd6N2fCSSLKEW7+k308DSHe/kvYF5Jn9f/8Jx3w=";
+    hash = "sha256-CTQ/z9ighdq443RftWjg6xbJKErWNkB9L7y/z+qLN4g=";
   };
 
   configureFlags = lib.optionals withAcme [
