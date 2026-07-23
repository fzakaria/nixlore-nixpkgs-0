From: "Deizuu" <120480615+Deizuu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] neural-amp-modeler-lv2: wrote meta.homepage as a literal string
Date: Thu, 23 Jul 2026 22:34:03 +0000
Message-ID: <545062.patch.d84a0aa79d8e@nixpkgs.nixlore.dev>
In-Reply-To: <545062@nixpkgs.nixlore.dev>
References: <545062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545062/commits/d84a0aa79d8ed5a585dff2934bff3240b4710f7c
X-GitHub-Login: Deizuu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neural-amp-modeler-lv2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/neural-amp-modeler-lv2/package.nix b/pkgs/by-name/ne/neural-amp-modeler-lv2/package.nix
index 5f40313d07da..2a88102154a7 100644
--- a/pkgs/by-name/ne/neural-amp-modeler-lv2/package.nix
+++ b/pkgs/by-name/ne/neural-amp-modeler-lv2/package.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
       lib.maintainers.Deizuu
     ];
     description = "Neural Amp Modeler LV2 plugin implementation";
-    homepage = finalAttrs.src.meta.homepage;
+    homepage = "https://github.com/mikeoliphant/neural-amp-modeler-lv2";
     license = lib.licenses.gpl3Only;
   };
 })
