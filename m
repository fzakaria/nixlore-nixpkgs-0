From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnu-efi: 4.0.2 -> 4.0.4
Date: Thu, 04 Dec 2025 20:14:56 +0000
Message-ID: <467914.patch.00d74851c1c2@nixpkgs.nixlore.dev>
In-Reply-To: <467914@nixpkgs.nixlore.dev>
References: <467914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467914/commits/00d74851c1c2f3f0aa64d66841f2f657f976bb2d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnu-efi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gn/gnu-efi/package.nix b/pkgs/by-name/gn/gnu-efi/package.nix
index 2100fc8343c8..0da38c8061a7 100644
--- a/pkgs/by-name/gn/gnu-efi/package.nix
+++ b/pkgs/by-name/gn/gnu-efi/package.nix
@@ -14,13 +14,13 @@ assert lib.assertMsg stdenv.hostPlatform.isEfi "gnu-efi may only be built for EF
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnu-efi";
-  version = "4.0.2";
+  version = "4.0.4";
 
   src = fetchFromGitHub {
     owner = "ncroxon";
     repo = "gnu-efi";
     tag = finalAttrs.version;
-    hash = "sha256-oIj0aNY4xU5OcO69TTjh5FcWzzkFd6jbenwzVvTXjqo=";
+    hash = "sha256-d0ndzFxhpxa6tqX9211y3mI4OFg7JZUvuCzGiPuhEAo=";
   };
 
   buildInputs = [ pciutils ];
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = with lib.licenses; [
       # This is a mess, upstream is aware.
       # The source for these is Fedora's SPDX identifier for this package.
-      # Fedora also has gpl2Only here, but 4.0.2 doesn't have gpl2Only code.
+      # Fedora also has gpl2Only here, but 4.0.4 doesn't have gpl2Only code.
       # However, both upstream and Fedora seems to have missed
       # bsdAxisNoDisclaimerUnmodified and MIT.
       bsd2
