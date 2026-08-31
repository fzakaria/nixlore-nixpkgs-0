From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasmedge: set `meta.mainProgram`
Date: Mon, 31 Aug 2026 20:03:36 +0000
Message-ID: <558522.patch.f4f370294258@nixpkgs.nixlore.dev>
In-Reply-To: <558522@nixpkgs.nixlore.dev>
References: <558522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558522/commits/f4f370294258b7c47751e97385fd55ee3050bd25
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasmedge/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wa/wasmedge/package.nix b/pkgs/by-name/wa/wasmedge/package.nix
index 4dd4f61bf68d..a551ddfb7e55 100644
--- a/pkgs/by-name/wa/wasmedge/package.nix
+++ b/pkgs/by-name/wa/wasmedge/package.nix
@@ -77,6 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Lightweight, high-performance, and extensible WebAssembly runtime for cloud native, edge, and decentralized applications";
     changelog = "https://github.com/WasmEdge/WasmEdge/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
+    mainProgram = "wasmedge";
     maintainers = with lib.maintainers; [ ilkecan ];
     platforms = lib.platforms.all;
   };
