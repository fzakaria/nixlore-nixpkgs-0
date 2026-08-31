From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/3]_yaziPlugins.sudo:_0-unstable-2026-08-26_=E2=86=92_0?= =?utf-8?q?-unstable-2026-08-30?=
Date: Mon, 31 Aug 2026 09:41:50 +0000
Message-ID: <558317.patch.f5a863155d08@nixpkgs.nixlore.dev>
In-Reply-To: <558317@nixpkgs.nixlore.dev>
References: <558317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558317/commits/f5a863155d086147d2eaef1980af1a29b4f042a1
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/TD-Sky/sudo.yazi/compare/74e17fe22810521430223ed10fb997cdce5c008d...e70796a3961a55ae0cfaa056a563fb931e8b96db
---
 pkgs/by-name/ya/yazi/plugins/sudo/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/sudo/default.nix b/pkgs/by-name/ya/yazi/plugins/sudo/default.nix
index 1e2d97befd50..1ed208d81548 100644
--- a/pkgs/by-name/ya/yazi/plugins/sudo/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/sudo/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "sudo.yazi";
-  version = "0-unstable-2026-08-26";
+  version = "0-unstable-2026-08-30";
 
   src = fetchFromGitHub {
     owner = "TD-Sky";
     repo = "sudo.yazi";
-    rev = "74e17fe22810521430223ed10fb997cdce5c008d";
-    hash = "sha256-+wjSDVkeL4K/1wVAPL7qph6TCMTWF/WYUghw4ggNYa8=";
+    rev = "e70796a3961a55ae0cfaa056a563fb931e8b96db";
+    hash = "sha256-gJgEVHJYjTOBUkUEyIMqmfuY4FP803cOU2VSHlM2+I4=";
   };
 
   meta = {
