From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] blender: alphabetize
Date: Sat, 08 Nov 2025 15:01:10 +0000
Message-ID: <459773.patch.249e49e38907@nixpkgs.nixlore.dev>
In-Reply-To: <459773@nixpkgs.nixlore.dev>
References: <459773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459773/commits/249e49e3890711299408b1e591cdee17f2f2134c
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blender/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
index f7c54e1451b7..5243b5fb15db 100644
--- a/pkgs/by-name/bl/blender/package.nix
+++ b/pkgs/by-name/bl/blender/package.nix
@@ -254,11 +254,11 @@ stdenv'.mkDerivation (finalAttrs: {
     openpgl
     (opensubdiv.override { inherit cudaSupport; })
     openvdb
+    onetbb
     potrace
     pugixml
     python3
     python3Packages.materialx
-    onetbb
     zlib
     zstd
   ]
