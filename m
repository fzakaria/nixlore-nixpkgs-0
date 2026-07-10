From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mendeley: 2.145.0 -> 2.148.0
Date: Fri, 10 Jul 2026 00:47:10 +0000
Message-ID: <540160.patch.106ef74c138e@nixpkgs.nixlore.dev>
In-Reply-To: <540160@nixpkgs.nixlore.dev>
References: <540160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540160/commits/106ef74c138e89b98d3c586d4f556a5a8defd8de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mendeley/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/mendeley/package.nix b/pkgs/by-name/me/mendeley/package.nix
index 2c3326af8a21..dbc74304cc3b 100644
--- a/pkgs/by-name/me/mendeley/package.nix
+++ b/pkgs/by-name/me/mendeley/package.nix
@@ -6,11 +6,11 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "mendeley";
-  version = "2.145.0";
+  version = "2.148.0";
 
   src = fetchurl {
     url = "https://static.mendeley.com/bin/desktop/mendeley-reference-manager-${finalAttrs.version}-x86_64.AppImage";
-    hash = "sha256-yuoNGAV6JuPfm5GagzD4R2ojBRpKo9aZ8K92jC63MQE=";
+    hash = "sha256-ZejpXyq5ILlvppBfj+F2zHhJ3dLJyGlCYHJlNISCSSs=";
   };
 
   strictDeps = true;
