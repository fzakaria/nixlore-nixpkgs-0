From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] makehuman: mark broken
Date: Mon, 11 May 2026 17:15:39 +0000
Message-ID: <519079.patch.ebb943a80031@nixpkgs.nixlore.dev>
In-Reply-To: <519079@nixpkgs.nixlore.dev>
References: <519079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519079/commits/ebb943a800310903ea8fc60bacdc99d732a343a3
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/ma/makehuman/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ma/makehuman/package.nix b/pkgs/by-name/ma/makehuman/package.nix
index 103f021ef60b..07aab7fe5956 100644
--- a/pkgs/by-name/ma/makehuman/package.nix
+++ b/pkgs/by-name/ma/makehuman/package.nix
@@ -107,5 +107,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "makehuman";
     maintainers = with lib.maintainers; [ elisesouche ];
     platforms = lib.platforms.all;
+    broken = true; # Added 2026-05-12
   };
 })
