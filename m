From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nghttp2: 1.70.0 -> 1.71.0
Date: Mon, 02 Nov 2026 16:11:54 +0000
Message-ID: <582298.patch.fa2e9989e8dd@nixpkgs.nixlore.dev>
In-Reply-To: <582298@nixpkgs.nixlore.dev>
References: <582298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582298/commits/fa2e9989e8dd6b761076dc76df2341c740fdab59
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/nghttp2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ng/nghttp2/package.nix b/pkgs/by-name/ng/nghttp2/package.nix
index 68a42a1826af..6d748cc4dfa5 100644
--- a/pkgs/by-name/ng/nghttp2/package.nix
+++ b/pkgs/by-name/ng/nghttp2/package.nix
@@ -44,11 +44,11 @@ assert enableJemalloc -> enableApp;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nghttp2";
-  version = "1.70.0";
+  version = "1.71.0";
 
   src = fetchurl {
     url = "https://github.com/nghttp2/nghttp2/releases/download/v${finalAttrs.version}/nghttp2-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-j6yh94qpmsO8F2ina34PazbY5qYsE4GHUbHSBfAvlAU=";
+    hash = "sha256-IlVe1/HKgLfNdmWe0tuqBBJC0dv7LBX4jv5Nk66VNTc=";
   };
 
   outputs = [
