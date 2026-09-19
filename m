From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pv: 1.11.0 -> 1.12.0
Date: Sat, 19 Sep 2026 04:31:14 +0000
Message-ID: <564784.patch.c99fd616d2fd@nixpkgs.nixlore.dev>
In-Reply-To: <564784@nixpkgs.nixlore.dev>
References: <564784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564784/commits/c99fd616d2fd384690df238d8025b42fead49c09
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pv/pv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pv/pv/package.nix b/pkgs/by-name/pv/pv/package.nix
index 1e89613cf82e..6de525e8df2e 100644
--- a/pkgs/by-name/pv/pv/package.nix
+++ b/pkgs/by-name/pv/pv/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pv";
-  version = "1.11.0";
+  version = "1.12.0";
 
   src = fetchurl {
     url = "https://www.ivarch.com/programs/sources/pv-${finalAttrs.version}.tar.gz";
-    hash = "sha256-/ALJ/CuCsgqSzI2Y+ES+Y/IqvZh1Go5KvIdeHYA2Yus=";
+    hash = "sha256-Mf29tEnHFDzSloVnvvdZnp8DGVDmFY7nu3bkCuv2/7g=";
   };
 
   # pv is used by syncoid (part of the sanoid package) by default
