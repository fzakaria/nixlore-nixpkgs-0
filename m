From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emoji-runner: 3.0.5 -> 3.0.6
Date: Mon, 20 Jul 2026 06:14:00 +0000
Message-ID: <543716.patch.b354f8b2afae@nixpkgs.nixlore.dev>
In-Reply-To: <543716@nixpkgs.nixlore.dev>
References: <543716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543716/commits/b354f8b2afae882c9fa5c8d883d0c8d95fbfcf45
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/emoji-runner/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/em/emoji-runner/package.nix b/pkgs/by-name/em/emoji-runner/package.nix
index 28d53d956ea2..c611178efd93 100644
--- a/pkgs/by-name/em/emoji-runner/package.nix
+++ b/pkgs/by-name/em/emoji-runner/package.nix
@@ -9,13 +9,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "emoji-runner";
-  version = "3.0.5";
+  version = "3.0.6";
 
   src = fetchFromGitHub {
     owner = "alex1701c";
     repo = "EmojiRunner";
     tag = finalAttrs.version;
-    hash = "sha256-Rt7Z0uEbzqRKxV1EpDr//RYaVr3D+Nj+7JS3EAO+hsM=";
+    hash = "sha256-bATM93BreumyKbyYwPZ8nXL44B3sfSPn7Ob6qHcbGhY=";
   };
 
   dontWrapQtApps = true;
