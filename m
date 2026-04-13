From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] voikko-fi: 2.5 -> 2.6
Date: Mon, 13 Apr 2026 12:35:21 +0000
Message-ID: <509552.patch.3745b4c0652d@nixpkgs.nixlore.dev>
In-Reply-To: <509552@nixpkgs.nixlore.dev>
References: <509552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509552/commits/3745b4c0652dceb61ea1b4ba7446bb87475c1a79
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/voikko-fi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vo/voikko-fi/package.nix b/pkgs/by-name/vo/voikko-fi/package.nix
index c51ccaae5d83..247f2a9cd874 100644
--- a/pkgs/by-name/vo/voikko-fi/package.nix
+++ b/pkgs/by-name/vo/voikko-fi/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "voikko-fi";
-  version = "2.5";
+  version = "2.6";
 
   src = fetchFromGitHub {
     owner = "voikko";
     repo = "corevoikko";
     tag = "rel-voikko-fi-${finalAttrs.version}";
-    hash = "sha256-0MIQ54dCxyAfdgYWmmTVF+Yfa15K2sjJyP1JNxwHP2M=";
+    hash = "sha256-yYV8DHhILpcAG9gbEO67fdrX44Z2hOqkLbp9bBTSNuk=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/voikko-fi";
