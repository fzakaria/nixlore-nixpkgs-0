From: "thelissimus" <thelissimus@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] saw-tools: 1.4 -> 1.5
Date: Sat, 28 Mar 2026 08:07:13 +0000
Message-ID: <504316.patch.3c2b9a7d3b50@nixpkgs.nixlore.dev>
In-Reply-To: <504316@nixpkgs.nixlore.dev>
References: <504316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504316/commits/3c2b9a7d3b50886c68e53346ac6f40b850b42d66
X-GitHub-Login: thelissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/saw-tools/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sa/saw-tools/package.nix b/pkgs/by-name/sa/saw-tools/package.nix
index 1136ccef30d7..28f0726c6619 100644
--- a/pkgs/by-name/sa/saw-tools/package.nix
+++ b/pkgs/by-name/sa/saw-tools/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "saw-tools";
-  version = "1.4";
+  version = "1.5";
 
   src = fetchurl {
     url = "https://github.com/GaloisInc/saw-script/releases/download/v${finalAttrs.version}/saw-${finalAttrs.version}-ubuntu-22.04-X64-with-solvers.tar.gz";
