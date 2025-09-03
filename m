From: "Markus Schneider" <mschneider@linkdot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] auto-multiple-choice: add missing dependency
Date: Wed, 03 Sep 2025 13:42:10 +0000
Message-ID: <439860.patch.a7fe40bbb1e7@nixpkgs.nixlore.dev>
In-Reply-To: <439860@nixpkgs.nixlore.dev>
References: <439860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439860/commits/a7fe40bbb1e7c97d9d5a69398c6a202dc251c8e7
X-GitHub-Login: mschneiderwng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/auto-multiple-choice/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/au/auto-multiple-choice/package.nix b/pkgs/by-name/au/auto-multiple-choice/package.nix
index 516fde63bc6d..8c64d64dd504 100644
--- a/pkgs/by-name/au/auto-multiple-choice/package.nix
+++ b/pkgs/by-name/au/auto-multiple-choice/package.nix
@@ -83,6 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
         Glib
         GlibObjectIntrospection
         Gtk3
+        HashMerge
         LocaleGettext
         OpenOfficeOODoc
         PerlMagick
