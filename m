From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ripwire: 0.6.8 -> 0.6.9
Date: Tue, 03 Nov 2026 09:23:24 +0000
Message-ID: <582604.patch.5994e43ef71b@nixpkgs.nixlore.dev>
In-Reply-To: <582604@nixpkgs.nixlore.dev>
References: <582604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582604/commits/5994e43ef71bceacaf85e442daecc09146644ddc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/ripwire/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ri/ripwire/package.nix b/pkgs/by-name/ri/ripwire/package.nix
index 78849f36d78e..5481293e30d6 100644
--- a/pkgs/by-name/ri/ripwire/package.nix
+++ b/pkgs/by-name/ri/ripwire/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ripwire";
-  version = "0.6.8";
+  version = "0.6.9";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "redhat-et";
     repo = "ripwire";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-F3jJkGOxlGtOgUYTgLyyQjpEu0RAmGDbkym7+JKm648=";
+    hash = "sha256-SvV3698FRFVf+6eaSmCGXcTNasxeFfI8KFm+JMshri0=";
   };
 
   # Unvendor tree-sitter
