From: "ostermayer" <ostermayer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fuse3: 3.18.2 -> 3.18.3
Date: Sat, 21 Nov 2026 13:46:45 +0000
Message-ID: <591316.patch.7da26c20a8e6@nixpkgs.nixlore.dev>
In-Reply-To: <591316@nixpkgs.nixlore.dev>
References: <591316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591316/commits/7da26c20a8e694958b768cecdc56d11cb24c4a3d
X-GitHub-Login: ostermayer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/libfuse/libfuse/releases/tag/fuse-3.18.3
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/os-specific/linux/fuse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/fuse/default.nix b/pkgs/os-specific/linux/fuse/default.nix
index f068d94b4e9a..579069bb1ea7 100644
--- a/pkgs/os-specific/linux/fuse/default.nix
+++ b/pkgs/os-specific/linux/fuse/default.nix
@@ -14,8 +14,8 @@ let
 in
 {
   fuse_3 = mkFuse {
-    version = "3.18.2";
-    hash = "sha256-QArQMSStVxwUo6CgU2JlXBdFWjzlGXfZk1AVGLGeE70=";
+    version = "3.18.3";
+    hash = "sha256-1LuXO7TU2MUP3OFx2khT1wQ3cNmrk87yXaE4V3F1BeA=";
   };
 }
 // lib.optionalAttrs config.allowAliases {
