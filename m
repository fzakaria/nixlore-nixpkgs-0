From: "bandithedoge" <bandithedoge@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anyrun-provider: set meta.mainProgram
Date: Mon, 05 Jan 2026 20:41:14 +0000
Message-ID: <477274.patch.d7277d2c0256@nixpkgs.nixlore.dev>
In-Reply-To: <477274@nixpkgs.nixlore.dev>
References: <477274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477274/commits/d7277d2c0256fb764e237f71845e0083e459967a
X-GitHub-Login: bandithedoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anyrun-provider/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/an/anyrun-provider/package.nix b/pkgs/by-name/an/anyrun-provider/package.nix
index fae29181f492..bb63dbda06b1 100644
--- a/pkgs/by-name/an/anyrun-provider/package.nix
+++ b/pkgs/by-name/an/anyrun-provider/package.nix
@@ -33,5 +33,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       NotAShelf
     ];
     platforms = lib.platforms.linux;
+    mainProgram = "anyrun-provider";
   };
 })
