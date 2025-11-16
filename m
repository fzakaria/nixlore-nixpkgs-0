From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vcpkg-tool: fix build by pinning fmt dependency to v11
Date: Sun, 16 Nov 2025 07:09:57 +0000
Message-ID: <462158.patch.6ae9eb588451@nixpkgs.nixlore.dev>
In-Reply-To: <462158@nixpkgs.nixlore.dev>
References: <462158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462158/commits/6ae9eb5884515463683c18d41cdb477d5ffb1e37
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vc/vcpkg-tool/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vc/vcpkg-tool/package.nix b/pkgs/by-name/vc/vcpkg-tool/package.nix
index 66f16a27dd51..5c0a43de1c2e 100644
--- a/pkgs/by-name/vc/vcpkg-tool/package.nix
+++ b/pkgs/by-name/vc/vcpkg-tool/package.nix
@@ -7,7 +7,7 @@
   cmake,
   cmakerc,
   curl,
-  fmt,
+  fmt_11,
   git,
   gzip,
   meson,
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     cmakerc
-    fmt
+    fmt_11
   ];
 
   patches = [
