From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdisk: 0.10 -> pdisk-10
Date: Wed, 19 Aug 2026 11:33:30 +0000
Message-ID: <554257.patch.900eee18aa18@nixpkgs.nixlore.dev>
In-Reply-To: <554257@nixpkgs.nixlore.dev>
References: <554257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554257/commits/900eee18aa184f22a3dc4b64857a557f0acfaa75
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdisk/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pd/pdisk/package.nix b/pkgs/by-name/pd/pdisk/package.nix
index 772dd2353c4d..53f6f0439759 100644
--- a/pkgs/by-name/pd/pdisk/package.nix
+++ b/pkgs/by-name/pd/pdisk/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pdisk";
-  version = "0.10";
+  version = "pdisk-10";
 
   src = fetchFromGitHub {
     owner = "apple-oss-distributions";
