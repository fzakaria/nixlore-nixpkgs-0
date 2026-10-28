From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] alacritty: use structuredAttrs
Date: Wed, 28 Oct 2026 22:37:09 +0000
Message-ID: <580264.patch.f04c7deb8595@nixpkgs.nixlore.dev>
In-Reply-To: <580264@nixpkgs.nixlore.dev>
References: <580264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580264/commits/f04c7deb8595a0998f27ff014707a7e477b04567
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alacritty/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/al/alacritty/package.nix b/pkgs/by-name/al/alacritty/package.nix
index ef3baea985b9..5adffd826c5d 100644
--- a/pkgs/by-name/al/alacritty/package.nix
+++ b/pkgs/by-name/al/alacritty/package.nix
@@ -51,6 +51,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "alacritty${lib.optionalString withGraphics "-graphics"}";
   version = "0.17.0";
 
+  __structuredAttrs = true;
+
   src =
     # by default we want the official package
     if !withGraphics then
