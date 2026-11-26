From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ledger-live-desktop: 4.28.0 -> 4.30.0
Date: Thu, 26 Nov 2026 10:57:59 +0000
Message-ID: <593561.patch.aa10c54dce86@nixpkgs.nixlore.dev>
In-Reply-To: <593561@nixpkgs.nixlore.dev>
References: <593561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593561/commits/aa10c54dce86cf15096a24cd04273c7106b77254
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1dd92d1d36b9a6b778260b8f8065a7cf48e2cf2c)
---
 pkgs/by-name/le/ledger-live-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/le/ledger-live-desktop/package.nix b/pkgs/by-name/le/ledger-live-desktop/package.nix
index 6f0507174872..87b0a9fa8568 100644
--- a/pkgs/by-name/le/ledger-live-desktop/package.nix
+++ b/pkgs/by-name/le/ledger-live-desktop/package.nix
@@ -8,11 +8,11 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "ledger-live-desktop";
-  version = "4.28.0";
+  version = "4.30.0";
 
   src = fetchurl {
     url = "https://download.live.ledger.com/ledger-live-desktop-${finalAttrs.version}-linux-x86_64.AppImage";
-    hash = "sha256-kaRhYhfcI5aOXaAPt3QtFm4X+a2DTHRANbn+lmY4jZo=";
+    hash = "sha256-ca8hz4LmMzxbwtE7cD2M8gUMad0E21J2r6ElyEb8yyk=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
