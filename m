From: "TimaFrolov" <tima1911@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catppuccin-whiskers: enable structuredAttrs
Date: Wed, 11 Nov 2026 17:48:04 +0000
Message-ID: <586823.patch.058aa69abab5@nixpkgs.nixlore.dev>
In-Reply-To: <586823@nixpkgs.nixlore.dev>
References: <586823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586823/commits/058aa69abab539cd9298894d8a129fd210243f66
X-GitHub-Login: TimaFrolov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catppuccin-whiskers/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ca/catppuccin-whiskers/package.nix b/pkgs/by-name/ca/catppuccin-whiskers/package.nix
index 7d28f73047ca..dcac63458ac4 100644
--- a/pkgs/by-name/ca/catppuccin-whiskers/package.nix
+++ b/pkgs/by-name/ca/catppuccin-whiskers/package.nix
@@ -22,6 +22,8 @@ rustPlatform.buildRustPackage {
 
   passthru.updateScript = nix-update-script { };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/catppuccin/whiskers";
     description = "Templating tool to simplify the creation of Catppuccin ports";
