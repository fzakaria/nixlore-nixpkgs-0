From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sing-box: 1.14.5 -> 1.14.6
Date: Wed, 02 Dec 2026 03:30:34 +0000
Message-ID: <596398.patch.fb405abe8c51@nixpkgs.nixlore.dev>
In-Reply-To: <596398@nixpkgs.nixlore.dev>
References: <596398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596398/commits/fb405abe8c513eed2f3a3d85c78150f2d2790d35
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2f06d522ecb4ad4aecf83712d77aac96a6931dd8)
---
 pkgs/by-name/si/sing-box/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/sing-box/package.nix b/pkgs/by-name/si/sing-box/package.nix
index 0637c07a80d2..59833e696577 100644
--- a/pkgs/by-name/si/sing-box/package.nix
+++ b/pkgs/by-name/si/sing-box/package.nix
@@ -19,7 +19,7 @@ assert lib.assertMsg (
 buildGoModule (finalAttrs: {
   pname = "sing-box";
   # NOTE: also update cronet-go
-  version = "1.14.5";
+  version = "1.14.6";
 
   __structuredAttrs = true;
 
@@ -28,7 +28,7 @@ buildGoModule (finalAttrs: {
     owner = "SagerNet";
     repo = "sing-box";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BID9YMyyqkx4itqzzBU48DFp3ndXU/J5x5kEss3GK4k=";
+    hash = "sha256-ljSllUK2d2cbemUhvdokdC7ULIfWW8o0k076yJ0fedY=";
   };
 
   # Remove distrusted CA certificates from the embedded root stores.
@@ -42,7 +42,7 @@ buildGoModule (finalAttrs: {
       common/certificate/{mozilla,chrome}.go
   '';
 
-  vendorHash = "sha256-oq5JCK4Y6p1YeRDAtPrSC/KcsaN6ioKoYk9k2W5ehNQ=";
+  vendorHash = "sha256-Vsqy2G/HJ9Kzoek3yciJPoOqRyH0b24rWNxQXCnjuZw=";
 
   tags = [
     "with_gvisor"
