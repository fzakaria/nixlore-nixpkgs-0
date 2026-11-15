From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastfetch-unwrapped: 2.70.0 -> 2.71.0
Date: Sun, 15 Nov 2026 10:40:58 +0000
Message-ID: <588544.patch.314a6f1e274e@nixpkgs.nixlore.dev>
In-Reply-To: <588544@nixpkgs.nixlore.dev>
References: <588544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588544/commits/314a6f1e274e3a6dc3ae6cd82ccfa19832107664
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastfetch-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fastfetch-unwrapped/package.nix b/pkgs/by-name/fa/fastfetch-unwrapped/package.nix
index ad38d62a5c99..7684f6e20834 100644
--- a/pkgs/by-name/fa/fastfetch-unwrapped/package.nix
+++ b/pkgs/by-name/fa/fastfetch-unwrapped/package.nix
@@ -48,7 +48,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fastfetch-unwrapped";
-  version = "2.70.0";
+  version = "2.71.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "fastfetch-cli";
     repo = "fastfetch";
     tag = finalAttrs.version;
-    hash = "sha256-WbgB9dvh+Iqyf1Ys6X/XH3YzKgLYTmaCp04LYOuFAhE=";
+    hash = "sha256-qjE9El3e91V6EGlxYDt5oYAa5y8NtC+7w4Isv+txzec=";
   };
 
   outputs = [
