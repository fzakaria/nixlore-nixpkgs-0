From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ledger-live-desktop: 4.28.0 -> 4.30.0
Date: Thu, 26 Nov 2026 07:19:54 +0000
Message-ID: <593468.patch.1dd92d1d36b9@nixpkgs.nixlore.dev>
In-Reply-To: <593468@nixpkgs.nixlore.dev>
References: <593468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593468/commits/1dd92d1d36b9a6b778260b8f8065a7cf48e2cf2c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
