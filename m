From: "Salvatore Giarracca" <salvogiarracca07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cursor-clip: removed unnecessary rec
Date: Wed, 18 Feb 2026 11:30:36 +0000
Message-ID: <491737.patch.6ebb17820252@nixpkgs.nixlore.dev>
In-Reply-To: <491737@nixpkgs.nixlore.dev>
References: <491737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491737/commits/6ebb1782025258ffb6fb7abcb5f00f9047f939b6
X-GitHub-Login: Salvogiarracca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cursor-clip/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cu/cursor-clip/package.nix b/pkgs/by-name/cu/cursor-clip/package.nix
index a263eef50783..5bebf0bdf8d7 100644
--- a/pkgs/by-name/cu/cursor-clip/package.nix
+++ b/pkgs/by-name/cu/cursor-clip/package.nix
@@ -8,7 +8,7 @@
   gtk4-layer-shell,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "cursor-clip";
   version = "unstable-2026-02-17";
 
