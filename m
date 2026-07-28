From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_yaziPlugins.vcs-files:_0-unstable-2026-06-18_?= =?utf-8?q?=E2=86=92_0-unstable-2026-07-26?=
Date: Tue, 28 Jul 2026 03:13:05 +0000
Message-ID: <546536.patch.f01d301b698e@nixpkgs.nixlore.dev>
In-Reply-To: <546536@nixpkgs.nixlore.dev>
References: <546536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546536/commits/f01d301b698e1710bdfecbcb7f8756034bb2d965
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/yazi-rs/plugins/compare/ae1335e11fe062661fb1a9d89644151d38f2d052...4c63ed34bae678b0dfaae44c33bf3fbb5fdda5a6
---
 pkgs/by-name/ya/yazi/plugins/vcs-files/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/vcs-files/default.nix b/pkgs/by-name/ya/yazi/plugins/vcs-files/default.nix
index a5efd5c9b620..6113f5590f55 100644
--- a/pkgs/by-name/ya/yazi/plugins/vcs-files/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/vcs-files/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "vcs-files.yazi";
-  version = "0-unstable-2026-06-18";
+  version = "0-unstable-2026-07-26";
 
   src = fetchFromGitHub {
     owner = "yazi-rs";
     repo = "plugins";
-    rev = "ae1335e11fe062661fb1a9d89644151d38f2d052";
-    hash = "sha256-KlwpFOfe+TXozd4yP+dXFO787pyg5+LBwAps6w1g9WI=";
+    rev = "4c63ed34bae678b0dfaae44c33bf3fbb5fdda5a6";
+    hash = "sha256-XakVwNsH/OUCHftW8kTL/VNmVnY/S9xjpMXI79GXZPA=";
   };
 
   meta = {
