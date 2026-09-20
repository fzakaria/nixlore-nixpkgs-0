From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nfswolf: mark as linux-only
Date: Sun, 20 Sep 2026 14:40:29 +0000
Message-ID: <565253.patch.d584bdf226a6@nixpkgs.nixlore.dev>
In-Reply-To: <565253@nixpkgs.nixlore.dev>
References: <565253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565253/commits/d584bdf226a6ed770a2484fb93922a32521ed6a7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nf/nfswolf/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/nf/nfswolf/package.nix b/pkgs/by-name/nf/nfswolf/package.nix
index db0c91400b47..ac270a103c56 100644
--- a/pkgs/by-name/nf/nfswolf/package.nix
+++ b/pkgs/by-name/nf/nfswolf/package.nix
@@ -37,5 +37,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "nfswolf";
+    platforms = lib.platforms.linux;
   };
 })
