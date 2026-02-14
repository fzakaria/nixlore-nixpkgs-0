From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nnn: adopt by sikmir
Date: Sat, 14 Feb 2026 08:40:13 +0000
Message-ID: <490328.patch.9d314f596ff2@nixpkgs.nixlore.dev>
In-Reply-To: <490328@nixpkgs.nixlore.dev>
References: <490328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490328/commits/9d314f596ff2ec01508fc13180a2af5d0c9482d1
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nn/nnn/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/nn/nnn/package.nix b/pkgs/by-name/nn/nnn/package.nix
index 760df31a7988..1577cb19589d 100644
--- a/pkgs/by-name/nn/nnn/package.nix
+++ b/pkgs/by-name/nn/nnn/package.nix
@@ -101,6 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/jarun/nnn/blob/v${finalAttrs.version}/CHANGELOG";
     license = lib.licenses.bsd2;
     platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ sikmir ];
     mainProgram = "nnn";
   };
 })
