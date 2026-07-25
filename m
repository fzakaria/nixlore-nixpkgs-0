From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] filebrowser: 2.63.18 -> 2.63.20
Date: Sat, 25 Jul 2026 23:40:56 +0000
Message-ID: <545789.patch.f76482dde7b6@nixpkgs.nixlore.dev>
In-Reply-To: <545789@nixpkgs.nixlore.dev>
References: <545789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545789/commits/f76482dde7b60a3b108d998081371c7ce32882f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/filebrowser/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/filebrowser/package.nix b/pkgs/by-name/fi/filebrowser/package.nix
index 0fcaa3ca2041..f4b7cef3a0ec 100644
--- a/pkgs/by-name/fi/filebrowser/package.nix
+++ b/pkgs/by-name/fi/filebrowser/package.nix
@@ -15,13 +15,13 @@
 }:
 
 let
-  version = "2.63.18";
+  version = "2.63.20";
 
   src = fetchFromGitHub {
     owner = "filebrowser";
     repo = "filebrowser";
     tag = "v${version}";
-    hash = "sha256-0j0i6bKKbyUi4O0wBT+xYjvywjRzAGd0/13Yh/dG5GA=";
+    hash = "sha256-TyCd3AAfc/qMSG1mYZ9OF5kiHTrSRuJ8EzBM5fNzqnA=";
   };
 
   frontend = stdenvNoCC.mkDerivation (finalAttrs: {
