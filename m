From: "MarkRijckenberg" <markrijckenberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] Update pkgs/by-name/hw/hwall/package.nix
Date: Fri, 07 Aug 2026 17:05:51 +0000
Message-ID: <550241.patch.2cc2a383e65f@nixpkgs.nixlore.dev>
In-Reply-To: <550241@nixpkgs.nixlore.dev>
References: <550241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550241/commits/2cc2a383e65ff76d225a506478a113a640286394
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Tomas Rivera <tomas.riveral@icloud.com>
---
 pkgs/by-name/hw/hwall/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/hw/hwall/package.nix b/pkgs/by-name/hw/hwall/package.nix
index 3d9b8a2818c0..520621a8353e 100644
--- a/pkgs/by-name/hw/hwall/package.nix
+++ b/pkgs/by-name/hw/hwall/package.nix
@@ -17,7 +17,7 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "pulpul-s";
     repo = "HWall";
-    rev = "d27a5e2d1a690c45ce4c05b3ddc39c9281728e7d";
+    tag = ${finalAttrs.version};
     hash = "sha256-4xl4WUgfa86YWoLxD0L7zVxzMddlDvNKbCi8z8JwqKo=";
   };
 
