From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/42] neothesia: install AppStream metainfo
Date: Wed, 14 Oct 2026 21:22:36 +0000
Message-ID: <574150.patch.d90801e2294f@nixpkgs.nixlore.dev>
In-Reply-To: <574150@nixpkgs.nixlore.dev>
References: <574150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574150/commits/d90801e2294f04e59b2a089a3ebcb9aad401dad8
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/ne/neothesia/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ne/neothesia/package.nix b/pkgs/by-name/ne/neothesia/package.nix
index 9aa6d9eb1dde..c3ef042f5e57 100644
--- a/pkgs/by-name/ne/neothesia/package.nix
+++ b/pkgs/by-name/ne/neothesia/package.nix
@@ -66,6 +66,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     install -Dm 644 flatpak/com.github.polymeilex.neothesia.desktop $out/share/applications/com.github.polymeilex.neothesia.desktop
     install -Dm 644 flatpak/com.github.polymeilex.neothesia.png $out/share/icons/hicolor/256x256/apps/com.github.polymeilex.neothesia.png
     install -Dm 644 default.sf2 $out/share/neothesia/default.sf2
+    install -Dm 644 flatpak/com.github.polymeilex.neothesia.metainfo.xml -t $out/share/metainfo
   '';
 
   meta = {
