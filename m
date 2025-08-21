From: "b521f771d8991e6f1d8e65ae05a8d783" <177119872+b521f771d8991e6f1d8e65ae05a8d783@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/41] Update package.nix
Date: Thu, 21 Aug 2025 11:31:21 +0000
Message-ID: <435551.patch.393a61332fad@nixpkgs.nixlore.dev>
In-Reply-To: <435551@nixpkgs.nixlore.dev>
References: <435551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435551/commits/393a61332fade1161aa63a459204909ffa13ec22
X-GitHub-Login: 223740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnustep-base-gcc/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gn/gnustep-base-gcc/package.nix b/pkgs/by-name/gn/gnustep-base-gcc/package.nix
index 6e0e0d3e843f..4c9b42fb2ede 100644
--- a/pkgs/by-name/gn/gnustep-base-gcc/package.nix
+++ b/pkgs/by-name/gn/gnustep-base-gcc/package.nix
@@ -3,6 +3,7 @@
   gobjcStdenv,
   gnustep-make-gcc,
   gnustep-base,
+fetchpatch,
 }:
 
 gobjcStdenv.mkDerivation (finalAttrs: {
