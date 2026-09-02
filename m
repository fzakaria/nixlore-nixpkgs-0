From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_067/100]_yaziPlugins.vcs-files:_0-unstable-2026-07-26_?= =?utf-8?q?=E2=86=92_0-unstable-2026-08-17?=
Date: Wed, 02 Sep 2026 23:15:25 +0000
Message-ID: <559318.patch.0873f5ff1fe5@nixpkgs.nixlore.dev>
In-Reply-To: <559318@nixpkgs.nixlore.dev>
References: <559318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559318/commits/0873f5ff1fe5f355b5dd73fb04cb192f711e9b65
X-GitHub-Login: raducu427
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/yazi-rs/plugins/compare/4c63ed34bae678b0dfaae44c33bf3fbb5fdda5a6...3d25b6705fb1fb7967dfe393cf1b4a2926ebc40b
---
 pkgs/by-name/ya/yazi/plugins/vcs-files/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/vcs-files/default.nix b/pkgs/by-name/ya/yazi/plugins/vcs-files/default.nix
index 6113f5590f55..37eda6c672d9 100644
--- a/pkgs/by-name/ya/yazi/plugins/vcs-files/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/vcs-files/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "vcs-files.yazi";
-  version = "0-unstable-2026-07-26";
+  version = "0-unstable-2026-08-17";
 
   src = fetchFromGitHub {
     owner = "yazi-rs";
     repo = "plugins";
-    rev = "4c63ed34bae678b0dfaae44c33bf3fbb5fdda5a6";
-    hash = "sha256-XakVwNsH/OUCHftW8kTL/VNmVnY/S9xjpMXI79GXZPA=";
+    rev = "3d25b6705fb1fb7967dfe393cf1b4a2926ebc40b";
+    hash = "sha256-vEm2AO1tEHnsX93LlxBytjFFNnwpnoZd86WiVQf67BU=";
   };
 
   meta = {
