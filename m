From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] wcc: add meta.mainProgram
Date: Mon, 01 Dec 2025 16:00:34 +0000
Message-ID: <466865.patch.31aa1a018c36@nixpkgs.nixlore.dev>
In-Reply-To: <466865@nixpkgs.nixlore.dev>
References: <466865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466865/commits/31aa1a018c36adc196c5eedce487339c964b2584
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bfcc5a4a34c660e02bcff134824c4726fcd7f802)
---
 pkgs/by-name/wc/wcc/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wc/wcc/package.nix b/pkgs/by-name/wc/wcc/package.nix
index 2f401bffe63e..2587bfd5a6f0 100644
--- a/pkgs/by-name/wc/wcc/package.nix
+++ b/pkgs/by-name/wc/wcc/package.nix
@@ -82,5 +82,6 @@ stdenv.mkDerivation (finalAttrs: {
       orivej
       DieracDelta
     ];
+    mainProgram = "wcc";
   };
 })
