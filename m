From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gccmakedep: 1.0.4 -> 1.0.5
Date: Wed, 15 Jul 2026 11:17:18 +0000
Message-ID: <542199.patch.10798017a0d1@nixpkgs.nixlore.dev>
In-Reply-To: <542199@nixpkgs.nixlore.dev>
References: <542199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542199/commits/10798017a0d11c81754dbca710e87cf7cfa786f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gc/gccmakedep/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gc/gccmakedep/package.nix b/pkgs/by-name/gc/gccmakedep/package.nix
index daa63e40bfd2..e06c9f3e09f1 100644
--- a/pkgs/by-name/gc/gccmakedep/package.nix
+++ b/pkgs/by-name/gc/gccmakedep/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gccmakedep";
-  version = "1.0.4";
+  version = "1.0.5";
 
   src = fetchurl {
     url = "mirror://xorg/individual/util/gccmakedep-${finalAttrs.version}.tar.xz";
-    hash = "sha256-UIj5h2n7Y8Mm6bnSy3yfSmMKKAHdHaBpcdCCkXbPJbY=";
+    hash = "sha256-/7aafNU5/iGdkY1GiL/5Q7nEGpAatSLWIiz6NesNi78=";
   };
 
   passthru.updateScript = writeScript "update-${finalAttrs.pname}" ''
