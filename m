From: =?utf-8?q?Martin_Ha=CC=88cker?= <spamfaenger@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] fresh-editor: add randoneering as maintainer
Date: Tue, 30 Dec 2025 11:13:13 +0000
Message-ID: <475278.patch.70e3a4506e10@nixpkgs.nixlore.dev>
In-Reply-To: <475278@nixpkgs.nixlore.dev>
References: <475278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475278/commits/70e3a4506e10dbc5ef8449991fd29626c86d11b8
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed in
https://github.com/NixOS/nixpkgs/pull/472278#issuecomment-3724255798
---
 pkgs/by-name/fr/fresh-editor/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fr/fresh-editor/package.nix b/pkgs/by-name/fr/fresh-editor/package.nix
index c5b994182160..542dfecb91b5 100644
--- a/pkgs/by-name/fr/fresh-editor/package.nix
+++ b/pkgs/by-name/fr/fresh-editor/package.nix
@@ -68,6 +68,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       chillcicada
       dwt
+      randoneering
     ];
     mainProgram = "fresh";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
