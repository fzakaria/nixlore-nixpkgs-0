From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nfs-utils: 3.1.1 -> 3.2.1
Date: Wed, 18 Nov 2026 21:23:32 +0000
Message-ID: <590075.patch.0e831b1555f0@nixpkgs.nixlore.dev>
In-Reply-To: <590075@nixpkgs.nixlore.dev>
References: <590075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590075/commits/0e831b1555f0ab2aaf529d7b31044c1bd31fcc6a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://www.kernel.org/pub/linux/utils/nfs-utils/3.2.1/3.2.1-Changelog
---
 pkgs/by-name/nf/nfs-utils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nf/nfs-utils/package.nix b/pkgs/by-name/nf/nfs-utils/package.nix
index f99cab7fb68f..ce768c8d0425 100644
--- a/pkgs/by-name/nf/nfs-utils/package.nix
+++ b/pkgs/by-name/nf/nfs-utils/package.nix
@@ -45,11 +45,11 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nfs-utils";
-  version = "3.1.1";
+  version = "3.2.1";
 
   src = fetchurl {
     url = "mirror://kernel/linux/utils/nfs-utils/${finalAttrs.version}/nfs-utils-${finalAttrs.version}.tar.xz";
-    hash = "sha256-fbwF64sygosyKHK3WaYss5ectBGPNE3YYWgT0TkOhOA=";
+    hash = "sha256-pUFj2N1Yn8hwSMYCkBG9oQGlgMJ3cKN3VYviQiqXavs=";
   };
 
   # libnfsidmap is built together with nfs-utils from the same source,
