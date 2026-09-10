From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_5/6]_yaziPlugins.vcs-files:_0-unstable-2026-09-01_?= =?utf-8?q?=E2=86=92_0-unstable-2026-09-09?=
Date: Thu, 10 Sep 2026 10:59:01 +0000
Message-ID: <561884.patch.157ffa6957d1@nixpkgs.nixlore.dev>
In-Reply-To: <561884@nixpkgs.nixlore.dev>
References: <561884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561884/commits/157ffa6957d1367a80c71c54dfe114c135ba3741
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/yazi-rs/plugins/compare/4dc7f1b6458c2578f4494f10d468c68c1082214f...58c4f4e2f4835cc9bf6751f39e3f7c574fc7f55a
---
 pkgs/by-name/ya/yazi/plugins/vcs-files/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/vcs-files/default.nix b/pkgs/by-name/ya/yazi/plugins/vcs-files/default.nix
index e0c605d6977b..efa3b1778b98 100644
--- a/pkgs/by-name/ya/yazi/plugins/vcs-files/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/vcs-files/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "vcs-files.yazi";
-  version = "0-unstable-2026-09-01";
+  version = "0-unstable-2026-09-09";
 
   src = fetchFromGitHub {
     owner = "yazi-rs";
     repo = "plugins";
-    rev = "4dc7f1b6458c2578f4494f10d468c68c1082214f";
-    hash = "sha256-BSAOkL4H4LVMbTRFv4kzGGRpLgtKkfNTEsDH2EQ219Q=";
+    rev = "58c4f4e2f4835cc9bf6751f39e3f7c574fc7f55a";
+    hash = "sha256-kwf9+KXOL5JXGDoEGdtwq+JujP8GVoOwDgz76FBM3xk=";
   };
 
   meta = {
