From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvd: add maintainer iedame
Date: Wed, 21 Oct 2026 18:57:26 +0000
Message-ID: <576953.patch.1601b57f58a5@nixpkgs.nixlore.dev>
In-Reply-To: <576953@nixpkgs.nixlore.dev>
References: <576953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576953/commits/1601b57f58a52590751794a0346545a8ea4742f8
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nv/nvd/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nv/nvd/package.nix b/pkgs/by-name/nv/nvd/package.nix
index 2cc7afa9f97e..350c5b90496c 100644
--- a/pkgs/by-name/nv/nvd/package.nix
+++ b/pkgs/by-name/nv/nvd/package.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromSourcehut {
     owner = "~khumba";
     repo = "nvd";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-3Fb6MDz4z41at3XpjLVng8NBwUJn/N7QBgU6Cbh0w98=";
   };
 
@@ -37,7 +37,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://khumba.net/projects/nvd";
     license = lib.licenses.asl20;
     mainProgram = "nvd";
-    maintainers = with lib.maintainers; [ khumba ];
+    maintainers = with lib.maintainers; [
+      iedame
+      khumba
+    ];
     platforms = lib.platforms.all;
   };
 })
