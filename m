From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/42] rio: install AppStream metainfo
Date: Wed, 14 Oct 2026 21:22:44 +0000
Message-ID: <574150.patch.eff3b2d0fb69@nixpkgs.nixlore.dev>
In-Reply-To: <574150@nixpkgs.nixlore.dev>
References: <574150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574150/commits/eff3b2d0fb69a591dbf3422699ec1d0359c97089
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/ri/rio/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ri/rio/package.nix b/pkgs/by-name/ri/rio/package.nix
index e657b3338116..a8f03f3b9b35 100644
--- a/pkgs/by-name/ri/rio/package.nix
+++ b/pkgs/by-name/ri/rio/package.nix
@@ -111,6 +111,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   postInstall = ''
     install -D -m 644 misc/rio.desktop -t $out/share/applications
+    install -D -m 644 misc/com.rioterm.Rio.metainfo.xml -t $out/share/metainfo
     install -D -m 644 misc/logo.svg \
                       $out/share/icons/hicolor/scalable/apps/rio.svg
 
