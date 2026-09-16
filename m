From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] river-filtile: restrict to linux platform
Date: Wed, 16 Sep 2026 13:57:35 +0000
Message-ID: <563906.patch.7ef68076096b@nixpkgs.nixlore.dev>
In-Reply-To: <563906@nixpkgs.nixlore.dev>
References: <563906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563906/commits/7ef68076096bf755484bf66812c2207d5297dc29
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/river-filtile/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ri/river-filtile/package.nix b/pkgs/by-name/ri/river-filtile/package.nix
index df134cd1d2c0..b5413563ee7b 100644
--- a/pkgs/by-name/ri/river-filtile/package.nix
+++ b/pkgs/by-name/ri/river-filtile/package.nix
@@ -28,5 +28,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ pkulak ];
     mainProgram = "filtile";
+    platforms = lib.platforms.linux;
   };
 })
