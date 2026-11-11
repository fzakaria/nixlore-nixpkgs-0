From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ggml: 0.28.0 -> 0.29.0
Date: Wed, 11 Nov 2026 20:13:11 +0000
Message-ID: <586887.patch.b63a65185ac2@nixpkgs.nixlore.dev>
In-Reply-To: <586887@nixpkgs.nixlore.dev>
References: <586887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586887/commits/b63a65185ac2115a1422ca461812e08c951bf172
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gg/ggml/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gg/ggml/package.nix b/pkgs/by-name/gg/ggml/package.nix
index f9bb91eab3b2..071e2169e32a 100644
--- a/pkgs/by-name/gg/ggml/package.nix
+++ b/pkgs/by-name/gg/ggml/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ggml";
-  version = "0.28.0";
+  version = "0.29.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ggml-org";
     repo = "ggml";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JMYJOOONWkgKWsntO4Ec2L1ouiK63FQ75d9Cf0cx484=";
+    hash = "sha256-C/DHJ9cPJfUJyn1pl/8hWb2yIVpT4StiJg2vhxE/bGI=";
   };
 
   # The cmake package does not handle absolute CMAKE_INSTALL_LIBDIR and CMAKE_INSTALL_INCLUDEDIR
