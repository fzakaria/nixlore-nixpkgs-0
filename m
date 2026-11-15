From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] clonehero: 1.1.0.6142 -> 1.1.0.6161
Date: Sun, 15 Nov 2026 19:13:42 +0000
Message-ID: <588706.patch.78cc9fc0a930@nixpkgs.nixlore.dev>
In-Reply-To: <588706@nixpkgs.nixlore.dev>
References: <588706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588706/commits/78cc9fc0a9302ad2fc6cb83a47bcfc03bde928f5
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clonehero/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clonehero/package.nix b/pkgs/by-name/cl/clonehero/package.nix
index 3907725915d4..6e4044a96e11 100644
--- a/pkgs/by-name/cl/clonehero/package.nix
+++ b/pkgs/by-name/cl/clonehero/package.nix
@@ -26,11 +26,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "clonehero";
-  version = "1.1.0.6142";
+  version = "1.1.0.6161";
 
   src = fetchurl {
     url = "https://github.com/clonehero-game/releases/releases/download/v${finalAttrs.version}-final/Linux.x86_64-Standalone.tar";
-    hash = "sha256-Vylx2TCSKDxdDVIAaia1Krjo+xKNz7QqNJbeJsiqIx0=";
+    hash = "sha256-hz/gdbaDA4UV5GzkPq8h5qIYIjc6VgkYtDM1dBYvbGg=";
   };
 
   __structuredAttrs = true;
