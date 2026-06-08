From: "humor-qeo" <humor_139@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ugee-s640-tablet-driver: enable strictDeps and __structuredAttrs
Date: Mon, 08 Jun 2026 11:38:45 +0000
Message-ID: <529487.patch.a8972a04e10d@nixpkgs.nixlore.dev>
In-Reply-To: <529487@nixpkgs.nixlore.dev>
References: <529487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529487/commits/a8972a04e10dae613814cfb6074fbb3553338913
X-GitHub-Login: humor-qeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ug/ugee-s640-tablet-driver/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ug/ugee-s640-tablet-driver/package.nix b/pkgs/by-name/ug/ugee-s640-tablet-driver/package.nix
index 7c8c66c7b1d0..f71fbd82a038 100644
--- a/pkgs/by-name/ug/ugee-s640-tablet-driver/package.nix
+++ b/pkgs/by-name/ug/ugee-s640-tablet-driver/package.nix
@@ -27,6 +27,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "ugee-s640-tablet-driver";
   version = "4.3.4";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchzip {
     url = "https://download.ugee.com.cn/upload/download/20241217/ugeeTablet-4.3.4-241031.tar.gz";
     name = "${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
