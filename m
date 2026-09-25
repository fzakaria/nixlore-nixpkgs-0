From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/20] tcpdirect: fix homepage
Date: Fri, 25 Sep 2026 22:34:04 +0000
Message-ID: <566990.patch.741d4c6eba65@nixpkgs.nixlore.dev>
In-Reply-To: <566990@nixpkgs.nixlore.dev>
References: <566990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566990/commits/741d4c6eba65e0832e6a3a5c6a11396660f32e3c
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tc/tcpdirect/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tc/tcpdirect/package.nix b/pkgs/by-name/tc/tcpdirect/package.nix
index b1361b7919e2..79576ad7f320 100644
--- a/pkgs/by-name/tc/tcpdirect/package.nix
+++ b/pkgs/by-name/tc/tcpdirect/package.nix
@@ -76,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Ultra low latency kernel bypass TCP and UDP implementation for AMD Solarflare network adapters";
-    homepage = "https://www.openonload.org";
+    homepage = "https://github.com/Xilinx-CNS/tcpdirect";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ YorikSar ];
     # ARM64 build fails, see https://github.com/Xilinx-CNS/onload/issues/253
