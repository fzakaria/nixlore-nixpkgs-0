From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishPlugins.tide: 6.2.0 -> 6.2.1
Date: Fri, 13 Nov 2026 07:28:19 +0000
Message-ID: <587544.patch.5067700811c8@nixpkgs.nixlore.dev>
In-Reply-To: <587544@nixpkgs.nixlore.dev>
References: <587544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587544/commits/5067700811c811a1fbffe95bc2d838f640cec9a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/tide.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/shells/fish/plugins/tide.nix b/pkgs/shells/fish/plugins/tide.nix
index 95382149eb80..d1c4da650eed 100644
--- a/pkgs/shells/fish/plugins/tide.nix
+++ b/pkgs/shells/fish/plugins/tide.nix
@@ -7,13 +7,13 @@
 # Refer to the following comment to get you setup: https://github.com/NixOS/nixpkgs/pull/201646#issuecomment-1320893716
 buildFishPlugin (finalAttrs: {
   pname = "tide";
-  version = "6.2.0";
+  version = "6.2.1";
 
   src = fetchFromGitHub {
     owner = "IlanCosman";
     repo = "tide";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1ApDjBUZ1o5UyfQijv9a3uQJ/ZuQFfpNmHiDWzoHyuw=";
+    hash = "sha256-IK4xXwZOYq81NDWlxdPN+HJ8ixnrn2iIAtQYOM8ZMKQ=";
   };
 
   #buildFishplugin will only move the .fish files, but tide has a tide configure function
