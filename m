From: "Pascal Wittmann" <pascal.wittmann@red6-es.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rnnoise-plugin: migrate to pcre2
Date: Fri, 19 Jun 2026 11:22:24 +0000
Message-ID: <533267.patch.8ab8fd0aeea4@nixpkgs.nixlore.dev>
In-Reply-To: <533267@nixpkgs.nixlore.dev>
References: <533267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533267/commits/8ab8fd0aeea4d4d28a6d3480b35fdfe58633ac60
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

part of #356387
---
 pkgs/by-name/rn/rnnoise-plugin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rn/rnnoise-plugin/package.nix b/pkgs/by-name/rn/rnnoise-plugin/package.nix
index 5816fda5f7cc..557baba05b08 100644
--- a/pkgs/by-name/rn/rnnoise-plugin/package.nix
+++ b/pkgs/by-name/rn/rnnoise-plugin/package.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
   freetype,
   gtk3-x11,
-  pcre,
+  pcre2,
   pkg-config,
   webkitgtk_4_1,
   libxrandr,
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     freetype
     gtk3-x11
-    pcre
+    pcre2
     libx11
     libxrandr
   ]
