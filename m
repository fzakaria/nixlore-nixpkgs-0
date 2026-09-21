From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goldboot: fix license
Date: Mon, 21 Sep 2026 10:35:17 +0000
Message-ID: <565493.patch.2c41d3a5230f@nixpkgs.nixlore.dev>
In-Reply-To: <565493@nixpkgs.nixlore.dev>
References: <565493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565493/commits/2c41d3a5230fb32b47f39806f85de0f5298f8348
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/go/goldboot/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/goldboot/package.nix b/pkgs/by-name/go/goldboot/package.nix
index c4bfe46363bc..99ed4f4a7fb3 100644
--- a/pkgs/by-name/go/goldboot/package.nix
+++ b/pkgs/by-name/go/goldboot/package.nix
@@ -49,7 +49,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Immutable infrastructure for the desktop";
     homepage = "https://github.com/fossable/goldboot";
     changelog = "https://github.com/fossable/goldboot/releases/tag/goldboot-v${finalAttrs.version}";
-    license = lib.licenses.agpl3Plus;
+    license = lib.licenses.unlicense;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ cilki ];
   };
