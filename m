From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mubeng: 0.22.0 -> 0.23.0
Date: Sun, 03 Aug 2025 06:34:46 +0000
Message-ID: <430543.patch.84afbb9bf217@nixpkgs.nixlore.dev>
In-Reply-To: <430543@nixpkgs.nixlore.dev>
References: <430543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430543/commits/84afbb9bf217ea0d7fb46d053a897742ee69b36f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kitabisa/mubeng/compare/refs/tags/v0.22.0...refs/tags/v0.23.0

Changelog: https://github.com/kitabisa/mubeng/releases/tag/v0.23.0
---
 pkgs/by-name/mu/mubeng/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/mubeng/package.nix b/pkgs/by-name/mu/mubeng/package.nix
index c0f0d801d1be..00371de9e1ad 100644
--- a/pkgs/by-name/mu/mubeng/package.nix
+++ b/pkgs/by-name/mu/mubeng/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "mubeng";
-  version = "0.22.0";
+  version = "0.23.0";
 
   src = fetchFromGitHub {
     owner = "mubeng";
     repo = "mubeng";
     tag = "v${version}";
-    hash = "sha256-YK3a975l/gMCaWxTB4gEQWAzzX+GRnYSvKksPmp3ZRA=";
+    hash = "sha256-Zd9Cl4sFf1neDHgydxp24k84JKTAkkLB9DKRfTnKHgc=";
   };
 
-  vendorHash = "sha256-qv8gAq7EohMNbwTfLeNhucKAzkYKzRbTpkoG5jTgKI0=";
+  vendorHash = "sha256-1YO4NOxHHoSF9waI7x7yRvO4HOrs3qqaQxo3tiCp4t4=";
 
   ldflags = [
     "-s"
