From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xlife: mark broken on darwin
Date: Thu, 11 Sep 2025 16:51:30 +0000
Message-ID: <442091.patch.801d030d039d@nixpkgs.nixlore.dev>
In-Reply-To: <442091@nixpkgs.nixlore.dev>
References: <442091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442091/commits/801d030d039d05209e146c4e8ee806388cb67726
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/job/nixpkgs/trunk/xlife.aarch64-darwin/all
---
 pkgs/by-name/xl/xlife/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xl/xlife/package.nix b/pkgs/by-name/xl/xlife/package.nix
index e6f58c5da24a..baf9f80f80eb 100644
--- a/pkgs/by-name/xl/xlife/package.nix
+++ b/pkgs/by-name/xl/xlife/package.nix
@@ -32,5 +32,6 @@ stdenv.mkDerivation {
     description = "Conway's Game of Life and other cellular automata, for X";
     license = licenses.hpndSellVariant;
     maintainers = with maintainers; [ djanatyn ];
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
