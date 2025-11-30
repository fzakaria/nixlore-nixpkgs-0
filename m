From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] wcc: add meta.mainProgram
Date: Sun, 30 Nov 2025 15:08:20 +0000
Message-ID: <466587.patch.bfcc5a4a34c6@nixpkgs.nixlore.dev>
In-Reply-To: <466587@nixpkgs.nixlore.dev>
References: <466587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466587/commits/bfcc5a4a34c660e02bcff134824c4726fcd7f802
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
