From: "r4v3n6101" <raven6107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openjk: add r4v3n6101 as a maintainer
Date: Tue, 18 Nov 2025 05:26:05 +0000
Message-ID: <462784.patch.cac88189887a@nixpkgs.nixlore.dev>
In-Reply-To: <462784@nixpkgs.nixlore.dev>
References: <462784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462784/commits/cac88189887acaa4820157e31669951ac7c65765
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openjk/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openjk/package.nix b/pkgs/by-name/op/openjk/package.nix
index fd5344648179..bd40403d56e7 100644
--- a/pkgs/by-name/op/openjk/package.nix
+++ b/pkgs/by-name/op/openjk/package.nix
@@ -159,6 +159,6 @@ stdenv.mkDerivation {
     homepage = "https://github.com/JACoders/OpenJK";
     license = lib.licenses.gpl2Only;
     platforms = with lib.platforms; linux ++ darwin;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ r4v3n6101 ];
   };
 }
