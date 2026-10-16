From: "suorcd" <github@bobot.lol>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] angie: 1.12.2 -> 1.12.3
Date: Fri, 16 Oct 2026 17:01:43 +0000
Message-ID: <574911.patch.b9e42d1a3fd0@nixpkgs.nixlore.dev>
In-Reply-To: <574911@nixpkgs.nixlore.dev>
References: <574911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574911/commits/b9e42d1a3fd0193fca79157743638474a27dae07
X-GitHub-Login: suorcd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Hermes Agent (deepseek-flash)
(cherry picked from commit 00c642b2d68e1bfd33755abb4fe1ec41fc0aad05)
---
 pkgs/servers/http/angie/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/angie/default.nix b/pkgs/servers/http/angie/default.nix
index 6b5334142c9b..e86a35a19a00 100644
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
