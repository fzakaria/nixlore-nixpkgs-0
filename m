From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] megacmd: 2.7.0 -> 2.7.1
Date: Mon, 23 Nov 2026 02:28:27 +0000
Message-ID: <591945.patch.3cd6a3d2a101@nixpkgs.nixlore.dev>
In-Reply-To: <591945@nixpkgs.nixlore.dev>
References: <591945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591945/commits/3cd6a3d2a1018876375298b687687b0253388f64
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/megacmd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/megacmd/package.nix b/pkgs/by-name/me/megacmd/package.nix
index 48f87ecebc47..af1aed4b684b 100644
--- a/pkgs/by-name/me/megacmd/package.nix
+++ b/pkgs/by-name/me/megacmd/package.nix
@@ -25,7 +25,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "megacmd";
-  version = "2.7.0";
+  version = "2.7.1";
 
   src = fetchFromGitHub {
     owner = "meganz";
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     tag = "${finalAttrs.version}_Linux";
     fetchSubmodules = true;
     postCheckout = "git -C $out/sdk rev-parse --short HEAD > $out/sdk/.gitrev";
-    hash = "sha256-UCjGfxr4BmRfcevmbsFmx1NjgCBNksh4qxYhw9Z3M3g=";
+    hash = "sha256-tG/V/xy0ga8umMhpsAQ6tzxJuSJc28X8f1FXH2FfBwc=";
   };
 
   __structuredAttrs = true;
