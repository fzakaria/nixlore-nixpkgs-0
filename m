From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lunacy: 14.1 -> 15.0
Date: Sun, 29 Nov 2026 00:49:19 +0000
Message-ID: <594818.patch.06fcbf17ec4d@nixpkgs.nixlore.dev>
In-Reply-To: <594818@nixpkgs.nixlore.dev>
References: <594818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594818/commits/06fcbf17ec4d70cecee071b60a9d18e8afee466e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lunacy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/lunacy/package.nix b/pkgs/by-name/lu/lunacy/package.nix
index 5f4dd221a682..15dc1c407e38 100644
--- a/pkgs/by-name/lu/lunacy/package.nix
+++ b/pkgs/by-name/lu/lunacy/package.nix
@@ -20,11 +20,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lunacy";
-  version = "14.1";
+  version = "15.0";
 
   src = fetchurl {
     url = "https://lcdn.icons8.com/setup/Lunacy_${finalAttrs.version}.deb";
-    hash = "sha256-riOlvd3ZxdCw5pe5v0R0jqVMpOFOiVfqxmgh8YqnPd0=";
+    hash = "sha256-y/18N27qzRUV2UDUJQmXIzgGXuCE6UhCIQrQ0epoWfI=";
   };
 
   buildInputs = [
