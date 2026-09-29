From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] ttf-bitstream-vera: enable `__structuredAttrs`
Date: Tue, 29 Sep 2026 09:36:27 +0000
Message-ID: <568192.patch.a6d3726a091e@nixpkgs.nixlore.dev>
In-Reply-To: <568192@nixpkgs.nixlore.dev>
References: <568192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568192/commits/a6d3726a091e9e2ffbdb562ca99d1d871b212ff1
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/ttf-bitstream-vera/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/tt/ttf-bitstream-vera/package.nix b/pkgs/by-name/tt/ttf-bitstream-vera/package.nix
index a4e759f1e852..8c64314facd1 100644
--- a/pkgs/by-name/tt/ttf-bitstream-vera/package.nix
+++ b/pkgs/by-name/tt/ttf-bitstream-vera/package.nix
@@ -10,6 +10,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "ttf-bitstream-vera";
   version = "1.10";
 
+  __structuredAttrs = true;
+
   src = fetchurl {
     url = "mirror://gnome/sources/ttf-bitstream-vera/${lib.versions.majorMinor finalAttrs.version}/ttf-bitstream-vera-${finalAttrs.version}.tar.bz2";
     hash = "sha256-21sn33u7MYA269t1rNPpjxvW62YI+3CmfUeM0kPReNw=";
