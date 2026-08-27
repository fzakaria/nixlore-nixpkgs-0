From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_yaziPlugins.sudo:_0-unstable-2026-08-23_=E2=86=92_0?= =?utf-8?q?-unstable-2026-08-26?=
Date: Thu, 27 Aug 2026 09:56:12 +0000
Message-ID: <556994.patch.53b4b7cce73a@nixpkgs.nixlore.dev>
In-Reply-To: <556994@nixpkgs.nixlore.dev>
References: <556994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556994/commits/53b4b7cce73ac5a84271f4ce9f7e5d3672ced1d2
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/TD-Sky/sudo.yazi/compare/be3670f3eae8c565e541d65e5f8f292f2e4f2398...74e17fe22810521430223ed10fb997cdce5c008d
---
 pkgs/by-name/ya/yazi/plugins/sudo/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/sudo/default.nix b/pkgs/by-name/ya/yazi/plugins/sudo/default.nix
index 01480fd698c3..1e2d97befd50 100644
--- a/pkgs/by-name/ya/yazi/plugins/sudo/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/sudo/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "sudo.yazi";
-  version = "0-unstable-2026-08-23";
+  version = "0-unstable-2026-08-26";
 
   src = fetchFromGitHub {
     owner = "TD-Sky";
     repo = "sudo.yazi";
-    rev = "be3670f3eae8c565e541d65e5f8f292f2e4f2398";
-    hash = "sha256-GNhoRnEKfA6otuXal87JWLW1bUW4Ago94BbQQ1ae3zA=";
+    rev = "74e17fe22810521430223ed10fb997cdce5c008d";
+    hash = "sha256-+wjSDVkeL4K/1wVAPL7qph6TCMTWF/WYUghw4ggNYa8=";
   };
 
   meta = {
