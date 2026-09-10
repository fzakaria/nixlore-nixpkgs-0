From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oath-toolkit: add license
Date: Thu, 10 Sep 2026 23:57:44 +0000
Message-ID: <562034.patch.6a133b2655c3@nixpkgs.nixlore.dev>
In-Reply-To: <562034@nixpkgs.nixlore.dev>
References: <562034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562034/commits/6a133b2655c3d2e0a347d3f61f09a23e18c265a7
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oa/oath-toolkit/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/oa/oath-toolkit/package.nix b/pkgs/by-name/oa/oath-toolkit/package.nix
index 464eec895a8f..36867044e6f7 100644
--- a/pkgs/by-name/oa/oath-toolkit/package.nix
+++ b/pkgs/by-name/oa/oath-toolkit/package.nix
@@ -33,5 +33,9 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ schnusch ];
     platforms = with lib.platforms; linux ++ darwin;
     mainProgram = "oathtool";
+    license = with lib.licenses; [
+      lgpl21Plus # Libraries
+      gpl3Plus # Tools
+    ];
   };
 })
