From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins.yatline-githead: 0-unstable-2025-05-31 -> 0-unstable-2026-01-30
Date: Fri, 30 Jan 2026 14:29:48 +0000
Message-ID: <485352.patch.ec709f6fd877@nixpkgs.nixlore.dev>
In-Reply-To: <485352@nixpkgs.nixlore.dev>
References: <485352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485352/commits/ec709f6fd8779d9be4ec1412ef2a831482fe76c0
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare:
https: //github.com/imsi32/yatline-githead.yazi/compare/f8f969e84c39ad4215334ea5012183a2a5a6160b...25a068d78838e463a7c34f3674a6f3b986756968
Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/by-name/ya/yazi/plugins/yatline-githead/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/yatline-githead/default.nix b/pkgs/by-name/ya/yazi/plugins/yatline-githead/default.nix
index fbd722c2732e..c5a40a87058e 100644
--- a/pkgs/by-name/ya/yazi/plugins/yatline-githead/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/yatline-githead/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "yatline-githead.yazi";
-  version = "0-unstable-2025-05-31";
+  version = "0-unstable-2026-01-30";
 
   src = fetchFromGitHub {
     owner = "imsi32";
     repo = "yatline-githead.yazi";
-    rev = "f8f969e84c39ad4215334ea5012183a2a5a6160b";
-    hash = "sha256-Cs8zSYtUfdCmKwIkJwQGyQNeSOmmpPvObCMnGm+32zg=";
+    rev = "25a068d78838e463a7c34f3674a6f3b986756968";
+    hash = "sha256-1BrqMwFff3wH+RntYSQkeuRZiBMdgK5v1c9h+QQ8XF8=";
   };
 
   meta = {
