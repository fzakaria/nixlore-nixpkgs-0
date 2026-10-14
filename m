From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/41] lapce: install AppStream metainfo
Date: Wed, 14 Oct 2026 21:22:32 +0000
Message-ID: <574150.patch.a327a3915734@nixpkgs.nixlore.dev>
In-Reply-To: <574150@nixpkgs.nixlore.dev>
References: <574150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574150/commits/a327a39157342816579dc8bd85c32d974d1137df
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/la/lapce/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/la/lapce/package.nix b/pkgs/by-name/la/lapce/package.nix
index 3e9b4a9fab78..c92f2b943d99 100644
--- a/pkgs/by-name/la/lapce/package.nix
+++ b/pkgs/by-name/la/lapce/package.nix
@@ -89,6 +89,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       ''
         install -Dm0644 $src/extra/images/logo.svg $out/share/icons/hicolor/scalable/apps/dev.lapce.lapce.svg
         install -Dm0644 $src/extra/linux/dev.lapce.lapce.desktop $out/share/applications/lapce.desktop
+        install -Dm0644 $src/extra/linux/dev.lapce.lapce.metainfo.xml -t $out/share/metainfo
 
         $STRIP -S $out/bin/lapce
 
