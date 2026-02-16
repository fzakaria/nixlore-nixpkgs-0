From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zcash: modernize derivation
Date: Mon, 16 Feb 2026 15:40:39 +0000
Message-ID: <491082.patch.17409fdbbe09@nixpkgs.nixlore.dev>
In-Reply-To: <491082@nixpkgs.nixlore.dev>
References: <491082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491082/commits/17409fdbbe09c56ab56755c2664a7c556957828d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zc/zcash/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/zc/zcash/package.nix b/pkgs/by-name/zc/zcash/package.nix
index 35fabb48b3aa..2fb2eed14c55 100644
--- a/pkgs/by-name/zc/zcash/package.nix
+++ b/pkgs/by-name/zc/zcash/package.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "zcash";
     repo = "zcash";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-XGq/cYUo43FcpmRDO2YiNLCuEQLsTFLBFC4M1wM29l8=";
   };
 
