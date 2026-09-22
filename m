From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opensubdiv: adopt
Date: Tue, 22 Sep 2026 15:24:29 +0000
Message-ID: <565893.patch.fbf0965742fd@nixpkgs.nixlore.dev>
In-Reply-To: <565893@nixpkgs.nixlore.dev>
References: <565893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565893/commits/fbf0965742fdaddd4b5cf9e280442be3b0336b51
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mostly only used in the dep tree of blender, which I maintain.
---
 pkgs/by-name/op/opensubdiv/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opensubdiv/package.nix b/pkgs/by-name/op/opensubdiv/package.nix
index 69cc30f7b2b3..4d0b97fa3b2d 100644
--- a/pkgs/by-name/op/opensubdiv/package.nix
+++ b/pkgs/by-name/op/opensubdiv/package.nix
@@ -129,7 +129,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "http://graphics.pixar.com/opensubdiv";
     broken = openclSupport && cudaSupport;
     platforms = lib.platforms.unix ++ lib.platforms.windows;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ amarshall ];
     license = lib.licenses.asl20;
   };
 })
