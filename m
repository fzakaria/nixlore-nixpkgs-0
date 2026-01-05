From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] limine: remove surfaceflinger from maintainers
Date: Mon, 05 Jan 2026 07:52:30 +0000
Message-ID: <477063.patch.8c7717e06d0a@nixpkgs.nixlore.dev>
In-Reply-To: <477063@nixpkgs.nixlore.dev>
References: <477063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477063/commits/8c7717e06d0ae34b5faf6ed0122de3ac4ef29458
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 608b3733651c637feaab6c3d7be8a9f9403cec16)
---
 pkgs/by-name/li/limine/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
index a83dc8824125..f5400cf8fc40 100644
--- a/pkgs/by-name/li/limine/package.nix
+++ b/pkgs/by-name/li/limine/package.nix
@@ -116,7 +116,6 @@ stdenv.mkDerivation (finalAttrs: {
       lzcunt
       prince213
       programmerlexi
-      surfaceflinger
       ryand56
     ];
   };
