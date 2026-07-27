From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnscrypt-proxy: 2.1.15 -> 2.1.18
Date: Mon, 27 Jul 2026 04:05:50 +0000
Message-ID: <546165.patch.a98e0b55a2ea@nixpkgs.nixlore.dev>
In-Reply-To: <546165@nixpkgs.nixlore.dev>
References: <546165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546165/commits/a98e0b55a2ea17692f43fd0f82aabd3ce62d24f7
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes:
https://github.com/DNSCrypt/dnscrypt-proxy/releases#release-2.1.18
https://github.com/DNSCrypt/dnscrypt-proxy/releases#release-2.1.17
https://github.com/DNSCrypt/dnscrypt-proxy/releases#release-2.1.16
---
 pkgs/by-name/dn/dnscrypt-proxy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dn/dnscrypt-proxy/package.nix b/pkgs/by-name/dn/dnscrypt-proxy/package.nix
index c683472437ce..d5ccec3c9e7e 100644
--- a/pkgs/by-name/dn/dnscrypt-proxy/package.nix
+++ b/pkgs/by-name/dn/dnscrypt-proxy/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "dnscrypt-proxy";
-  version = "2.1.15";
+  version = "2.1.18";
 
   vendorHash = null;
 
@@ -18,13 +18,13 @@ buildGoModule (finalAttrs: {
     owner = "DNSCrypt";
     repo = "dnscrypt-proxy";
     rev = finalAttrs.version;
-    hash = "sha256-o6XZR3w1LfyCGOcF6Gzp39neMp5QjbTxQdL8A81AakM=";
+    hash = "sha256-Ol1S2dNVLvXjRbKFf+rlTHtbvybu8fO6DcMoJIgUArY=";
   };
 
   patches = [
     (fetchpatch {
       url = "https://gitlab.archlinux.org/archlinux/packaging/packages/dnscrypt-proxy/-/raw/main/0001-Make-configuration-file-hierarchy-compliant.patch";
-      hash = "sha256-qsbKcgeB/g388TERH8nYy/kfMSN5a21fbUoa80ZMgW4=";
+      hash = "sha256-DDHDEd812ko7qYgu0zTn4toek9KZRVQEarxZIe1Mrcg=";
     })
   ];
 
