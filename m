From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xf86-video-ast: 1.2.0 -> 1.2.1
Date: Sun, 11 Jan 2026 00:37:47 +0000
Message-ID: <478884.patch.4eb3d1b4eefb@nixpkgs.nixlore.dev>
In-Reply-To: <478884@nixpkgs.nixlore.dev>
References: <478884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478884/commits/4eb3d1b4eefb931565ee13374c10f29a49ae4b3a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xf86-video-ast/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xf86-video-ast/package.nix b/pkgs/by-name/xf/xf86-video-ast/package.nix
index c8283bafd934..541cc6da00bd 100644
--- a/pkgs/by-name/xf/xf86-video-ast/package.nix
+++ b/pkgs/by-name/xf/xf86-video-ast/package.nix
@@ -12,7 +12,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xf86-video-ast";
-  version = "1.2.0";
+  version = "1.2.1";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "driver";
     repo = "xf86-video-ast";
     tag = "xf86-video-ast-${finalAttrs.version}";
-    hash = "sha256-5fZ0+6Jf/QBuR9l2lOsh4RQEGKrR9XttEvwOVO8w3t4=";
+    hash = "sha256-Xz9ZvngAsEb/9+YOGOkJQIbFzofKw+2V6sST8Ry2tvo=";
   };
 
   strictDeps = true;
