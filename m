From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnome-color-manager: enable structuredAttrs
Date: Wed, 04 Nov 2026 11:04:17 +0000
Message-ID: <583145.patch.bd8db406b5a7@nixpkgs.nixlore.dev>
In-Reply-To: <583145@nixpkgs.nixlore.dev>
References: <583145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583145/commits/bd8db406b5a7346d6f992dd80ecb596674eb5426
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5232f75de45341276acd4235a5b87055ae5cfe07)
---
 pkgs/by-name/gn/gnome-color-manager/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gn/gnome-color-manager/package.nix b/pkgs/by-name/gn/gnome-color-manager/package.nix
index f19e36c3aa64..430d6a4b3a38 100644
--- a/pkgs/by-name/gn/gnome-color-manager/package.nix
+++ b/pkgs/by-name/gn/gnome-color-manager/package.nix
@@ -44,6 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   passthru = {
     updateScript = gnome.updateScript {
