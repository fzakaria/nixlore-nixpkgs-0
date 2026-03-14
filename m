From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboot: Add meta.homepage link
Date: Sat, 14 Mar 2026 15:49:14 +0000
Message-ID: <499858.patch.dadf150432f0@nixpkgs.nixlore.dev>
In-Reply-To: <499858@nixpkgs.nixlore.dev>
References: <499858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499858/commits/dadf150432f0cafd567f59a78001cd9a4de30aa5
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netboot/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ne/netboot/package.nix b/pkgs/by-name/ne/netboot/package.nix
index fea31de59dcc..a3a61b1ef189 100644
--- a/pkgs/by-name/ne/netboot/package.nix
+++ b/pkgs/by-name/ne/netboot/package.nix
@@ -38,6 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Mini PXE server";
+    homepage = "https://netboot.sourceforge.net";
     maintainers = with lib.maintainers; [ raskin ];
     platforms = [
       "x86_64-linux"
