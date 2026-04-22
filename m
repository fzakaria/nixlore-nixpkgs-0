From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] figtree: add ners to maintainers
Date: Wed, 22 Apr 2026 07:59:58 +0000
Message-ID: <512291.patch.070f0e9c5133@nixpkgs.nixlore.dev>
In-Reply-To: <512291@nixpkgs.nixlore.dev>
References: <512291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512291/commits/070f0e9c5133b7c0ae83ef108ed138dea801deeb
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/figtree/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/figtree/package.nix b/pkgs/by-name/fi/figtree/package.nix
index 6aeb56581ad0..bfa5dc9224b5 100644
--- a/pkgs/by-name/fi/figtree/package.nix
+++ b/pkgs/by-name/fi/figtree/package.nix
@@ -24,7 +24,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://github.com/erikdkennedy/figtree";
     description = "Simple and friendly geometric sans serif font";
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ mrcjkb ];
+    maintainers = with lib.maintainers; [
+      mrcjkb
+      ners
+    ];
     license = lib.licenses.ofl;
   };
 })
