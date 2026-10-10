From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moria: 0.2.1 -> 0.3.0
Date: Sat, 10 Oct 2026 08:10:15 +0000
Message-ID: <572386.patch.ab08d0c84fb6@nixpkgs.nixlore.dev>
In-Reply-To: <572386@nixpkgs.nixlore.dev>
References: <572386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572386/commits/ab08d0c84fb6d1187cc41faaba23210e0ad89a69
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moria/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/moria/package.nix b/pkgs/by-name/mo/moria/package.nix
index f20cf4464abd..caaa5712fc59 100644
--- a/pkgs/by-name/mo/moria/package.nix
+++ b/pkgs/by-name/mo/moria/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "moria";
-  version = "0.2.1";
+  version = "0.3.0";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "nmatt0";
     repo = "moria";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-okeAzE2qUO6i1a4kyp+IjsH7OOyBCAMQv+dzgBR73o8=";
+    hash = "sha256-l06Xrm/osiUxkCcgSjhGp3LIW/5nLDka5S/QLzlEZ/0=";
   };
 
   nativeBuildInputs = [ cmake ];
