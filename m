From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mendeley: 2.149.0 -> 2.150.0
Date: Thu, 15 Oct 2026 00:51:39 +0000
Message-ID: <574210.patch.47abf6c1c181@nixpkgs.nixlore.dev>
In-Reply-To: <574210@nixpkgs.nixlore.dev>
References: <574210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574210/commits/47abf6c1c181ab0b5f5491397450347ab32e1127
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mendeley/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/mendeley/package.nix b/pkgs/by-name/me/mendeley/package.nix
index 56adc3b1da91..60ff5d5f969d 100644
--- a/pkgs/by-name/me/mendeley/package.nix
+++ b/pkgs/by-name/me/mendeley/package.nix
@@ -6,11 +6,11 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "mendeley";
-  version = "2.149.0";
+  version = "2.150.0";
 
   src = fetchurl {
     url = "https://static.mendeley.com/bin/desktop/mendeley-reference-manager-${finalAttrs.version}-x86_64.AppImage";
-    hash = "sha256-XarirKKV7hyW+I5kfRLWX78yS2BiLJOL16/Vw0vGswg=";
+    hash = "sha256-SSvL2GprttW3goYP6G47qmkZwJL5XF1Vv2kwh362wGg=";
   };
 
   strictDeps = true;
