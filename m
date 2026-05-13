From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yj: add xyenon as maintainer
Date: Wed, 13 May 2026 07:50:29 +0000
Message-ID: <519682.patch.3ba92e101a2c@nixpkgs.nixlore.dev>
In-Reply-To: <519682@nixpkgs.nixlore.dev>
References: <519682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519682/commits/3ba92e101a2cc2333384371af11f179774970940
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yj/yj/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/yj/yj/package.nix b/pkgs/by-name/yj/yj/package.nix
index 5ad7e7aefaf4..e315b1d09157 100644
--- a/pkgs/by-name/yj/yj/package.nix
+++ b/pkgs/by-name/yj/yj/package.nix
@@ -27,7 +27,7 @@ buildGoModule (finalAttrs: {
     description = "Convert YAML <=> TOML <=> JSON <=> HCL";
     license = lib.licenses.asl20;
     mainProgram = "yj";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ xyenon ];
     homepage = "https://github.com/sclevine/yj";
   };
 })
