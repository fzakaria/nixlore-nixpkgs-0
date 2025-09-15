From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sniffnet: add ngi to meta.teams
Date: Mon, 15 Sep 2025 10:22:37 +0000
Message-ID: <443116.patch.8907f31de0eb@nixpkgs.nixlore.dev>
In-Reply-To: <443116@nixpkgs.nixlore.dev>
References: <443116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443116/commits/8907f31de0ebd8d6026610d6fba0f128b88be320
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/sniffnet/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sn/sniffnet/package.nix b/pkgs/by-name/sn/sniffnet/package.nix
index 68fc9fde2648..8b4abb822aa9 100644
--- a/pkgs/by-name/sn/sniffnet/package.nix
+++ b/pkgs/by-name/sn/sniffnet/package.nix
@@ -100,6 +100,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       asl20
     ];
     maintainers = with lib.maintainers; [ figsoda ];
+    teams = [ lib.teams.ngi ];
     mainProgram = "sniffnet";
   };
 })
