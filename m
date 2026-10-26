From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fwupd-efi: 1.8 -> 1.9
Date: Mon, 26 Oct 2026 14:56:25 +0000
Message-ID: <579258.patch.ec3ae18a3839@nixpkgs.nixlore.dev>
In-Reply-To: <579258@nixpkgs.nixlore.dev>
References: <579258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579258/commits/ec3ae18a38392f787a94485f11ec19a874822aa4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fw/fwupd-efi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fw/fwupd-efi/package.nix b/pkgs/by-name/fw/fwupd-efi/package.nix
index dbabf33c6b7e..2ab2225ab738 100644
--- a/pkgs/by-name/fw/fwupd-efi/package.nix
+++ b/pkgs/by-name/fw/fwupd-efi/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fwupd-efi";
-  version = "1.8";
+  version = "1.9";
 
   src = fetchFromGitHub {
     owner = "fwupd";
     repo = "fwupd-efi";
     rev = "${finalAttrs.version}";
-    hash = "sha256-resmgi+t1YahXWxt1ZPgAXW3L0ejBclwcA8W8AS31is=";
+    hash = "sha256-yjNlai7NhHYCACdIiCvWEBfweN6U86g/kGHNNji/vnE=";
   };
 
   nativeBuildInputs = [
