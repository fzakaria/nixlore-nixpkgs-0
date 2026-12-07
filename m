From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_4/4]_yaziPlugins.projects:_0-unstable-2026-11-02_?= =?utf-8?q?=E2=86=92_0-unstable-2026-11-30?=
Date: Mon, 07 Dec 2026 17:56:51 +0000
Message-ID: <598852.patch.8cf4cb3e537e@nixpkgs.nixlore.dev>
In-Reply-To: <598852@nixpkgs.nixlore.dev>
References: <598852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598852/commits/8cf4cb3e537eb2966298a23668ca295cbd7b836e
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/MasouShizuka/projects.yazi/compare/991501f5a5d5fc037a7143c65ec6efdbeee46426...65357d3e76a33c4d1320133323da93b14bd7edcc
---
 pkgs/by-name/ya/yazi/plugins/projects/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/projects/default.nix b/pkgs/by-name/ya/yazi/plugins/projects/default.nix
index 923930b9d996..898ae33f51c1 100644
--- a/pkgs/by-name/ya/yazi/plugins/projects/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/projects/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "projects.yazi";
-  version = "0-unstable-2026-11-02";
+  version = "0-unstable-2026-11-30";
 
   src = fetchFromGitHub {
     owner = "MasouShizuka";
     repo = "projects.yazi";
-    rev = "991501f5a5d5fc037a7143c65ec6efdbeee46426";
-    hash = "sha256-N8pb/hdWU5XSChadBbZGkcKkUq/9iY+FfrBZ7ffn+E4=";
+    rev = "65357d3e76a33c4d1320133323da93b14bd7edcc";
+    hash = "sha256-1BwcuHxkq6rSSxTGHhIIF+R+6H0AVd0gomp04GsRhVA=";
   };
 
   meta = {
