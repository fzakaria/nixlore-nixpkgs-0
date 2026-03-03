From: =?utf-8?q?Martin_Ha=CC=88cker?= <spamfaenger@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/19] fresh-editor: add randoneering as maintainer
Date: Tue, 03 Mar 2026 06:37:35 +0000
Message-ID: <496105.patch.84f9e294248d@nixpkgs.nixlore.dev>
In-Reply-To: <496105@nixpkgs.nixlore.dev>
References: <496105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496105/commits/84f9e294248d82f29467e3b284c725a5e0eb662b
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed in
https://github.com/NixOS/nixpkgs/pull/472278#issuecomment-3724255798

(cherry picked from commit 70e3a4506e10dbc5ef8449991fd29626c86d11b8)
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
