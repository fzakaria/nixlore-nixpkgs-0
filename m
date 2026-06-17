From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xaos: add coolcuber as maintainer
Date: Wed, 17 Jun 2026 17:46:27 +0000
Message-ID: <532740.patch.a161f4aa5a4c@nixpkgs.nixlore.dev>
In-Reply-To: <532740@nixpkgs.nixlore.dev>
References: <532740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532740/commits/a161f4aa5a4cd0087a614c0412bd78f62978969d
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xa/xaos/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xa/xaos/package.nix b/pkgs/by-name/xa/xaos/package.nix
index 40f9172eef24..ed899d4d149e 100644
--- a/pkgs/by-name/xa/xaos/package.nix
+++ b/pkgs/by-name/xa/xaos/package.nix
@@ -70,5 +70,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://xaos-project.github.io/";
     license = lib.licenses.gpl2Plus;
     platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ coolcuber ];
   };
 })
