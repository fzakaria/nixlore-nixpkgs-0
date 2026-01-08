From: "GitHub Actions" <actions@github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] middledrag: 1.4.2.5
Date: Thu, 08 Jan 2026 03:26:21 +0000
Message-ID: <477963.patch.b854b81ead08@nixpkgs.nixlore.dev>
In-Reply-To: <477963@nixpkgs.nixlore.dev>
References: <477963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477963/commits/b854b81ead08ea01084c901b691b752729fcbf9e
X-GitHub-Login: NullPointerDepressiveDisorder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/middledrag/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/middledrag/package.nix b/pkgs/by-name/mi/middledrag/package.nix
index cac14d167814..d00cccd99afa 100644
--- a/pkgs/by-name/mi/middledrag/package.nix
+++ b/pkgs/by-name/mi/middledrag/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "middledrag";
-  version = "1.4.2.4";
+  version = "1.4.2.5";
 
   src = fetchurl {
     url = "https://github.com/NullPointerDepressiveDisorder/MiddleDrag/releases/download/v${finalAttrs.version}/MiddleDrag-${finalAttrs.version}.pkg";
-    hash = "sha256-1p81RpfbVz9d+1Utx7LiMoK8cn0pKOndOWDl8nUyr7w=";
+    hash = "sha256-Q7/Js6lqArHcftJCuTcvWofY1aYNdJSWeIxvsG+sqEc=";
   };
 
   strictDeps = true;
