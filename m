From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qownnotes: 26.10.11 -> 26.11.5
Date: Fri, 06 Nov 2026 14:35:24 +0000
Message-ID: <584035.patch.8f786982c400@nixpkgs.nixlore.dev>
In-Reply-To: <584035@nixpkgs.nixlore.dev>
References: <584035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584035/commits/8f786982c40030f8e531eb59c31f3022de95ac21
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qo/qownnotes/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qo/qownnotes/package.nix b/pkgs/by-name/qo/qownnotes/package.nix
index 88de74424b0e..f2af018956ad 100644
--- a/pkgs/by-name/qo/qownnotes/package.nix
+++ b/pkgs/by-name/qo/qownnotes/package.nix
@@ -19,11 +19,11 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "qownnotes";
   appname = "QOwnNotes";
-  version = "26.10.11";
+  version = "26.11.5";
 
   src = fetchurl {
     url = "https://github.com/pbek/QOwnNotes/releases/download/v${finalAttrs.version}/qownnotes-${finalAttrs.version}.tar.xz";
-    hash = "sha256-xGDfTNTKWM/RQ22YhLjyO7w/pXhbkdrSo5xVfb7aRSQ=";
+    hash = "sha256-O3MRk1bUfQcRGSjB9BjR7GdtQdE01x949XkWRjcFNno=";
   };
 
   nativeBuildInputs = [
