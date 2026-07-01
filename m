From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xaos: add coolcuber as maintainer
Date: Wed, 01 Jul 2026 13:31:43 +0000
Message-ID: <537427.patch.77de5b3346dd@nixpkgs.nixlore.dev>
In-Reply-To: <537427@nixpkgs.nixlore.dev>
References: <537427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537427/commits/77de5b3346dd2ad6217c6d77847aeed5a751fd50
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a161f4aa5a4cd0087a614c0412bd78f62978969d)
---
 pkgs/by-name/xa/xaos/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xa/xaos/package.nix b/pkgs/by-name/xa/xaos/package.nix
index 554b4576c030..ff631444d357 100644
--- a/pkgs/by-name/xa/xaos/package.nix
+++ b/pkgs/by-name/xa/xaos/package.nix
@@ -70,5 +70,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://xaos-project.github.io/";
     license = lib.licenses.gpl2Plus;
     platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ coolcuber ];
   };
 })
