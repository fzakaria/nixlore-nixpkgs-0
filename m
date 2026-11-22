From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emoji-runner: 3.0.6 -> 3.0.8
Date: Sun, 22 Nov 2026 18:15:14 +0000
Message-ID: <591803.patch.d59c0c319887@nixpkgs.nixlore.dev>
In-Reply-To: <591803@nixpkgs.nixlore.dev>
References: <591803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591803/commits/d59c0c319887c056fcd5d56e91c5bcd17ab2fc6a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/emoji-runner/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/em/emoji-runner/package.nix b/pkgs/by-name/em/emoji-runner/package.nix
index c611178efd93..a278bdb20155 100644
--- a/pkgs/by-name/em/emoji-runner/package.nix
+++ b/pkgs/by-name/em/emoji-runner/package.nix
@@ -9,13 +9,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "emoji-runner";
-  version = "3.0.6";
+  version = "3.0.8";
 
   src = fetchFromGitHub {
     owner = "alex1701c";
     repo = "EmojiRunner";
     tag = finalAttrs.version;
-    hash = "sha256-bATM93BreumyKbyYwPZ8nXL44B3sfSPn7Ob6qHcbGhY=";
+    hash = "sha256-3uMk4PaKE3rTnhJueu7L6u4BX7ev+SSDak8o0l6enQU=";
   };
 
   dontWrapQtApps = true;
