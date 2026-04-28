From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/42] ida-free: update changelog
Date: Tue, 28 Apr 2026 22:01:10 +0000
Message-ID: <514568.patch.7afcee04170e@nixpkgs.nixlore.dev>
In-Reply-To: <514568@nixpkgs.nixlore.dev>
References: <514568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514568/commits/7afcee04170ed3fa4b1da3e7a36824eb4820d08a
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/id/ida-free/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/id/ida-free/package.nix b/pkgs/by-name/id/ida-free/package.nix
index e07daa88bb21..a7f062f16f56 100644
--- a/pkgs/by-name/id/ida-free/package.nix
+++ b/pkgs/by-name/id/ida-free/package.nix
@@ -155,7 +155,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Freeware version of the world's smartest and most feature-full disassembler";
     homepage = "https://hex-rays.com/ida-free/";
-    changelog = "https://hex-rays.com/products/ida/news/";
+    changelog = "https://docs.hex-rays.com/release-notes";
     license = lib.licenses.unfree;
     mainProgram = "ida";
     maintainers = with lib.maintainers; [ msanft ];
