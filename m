From: "Johan Thomsen" <write@ownrisk.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] coredns: add johanot as maintainer
Date: Mon, 15 Dec 2025 12:59:43 +0000
Message-ID: <471020.patch.c38b1bba37a7@nixpkgs.nixlore.dev>
In-Reply-To: <471020@nixpkgs.nixlore.dev>
References: <471020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471020/commits/c38b1bba37a7b1f69c3dadbd618357fd65fdae7d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 05d5e54291c2e0d21b7fb7ea0e3309b32840f4e0)
---
 pkgs/by-name/co/coredns/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/co/coredns/package.nix b/pkgs/by-name/co/coredns/package.nix
index e18316be9e1b..982b34bd4550 100644
--- a/pkgs/by-name/co/coredns/package.nix
+++ b/pkgs/by-name/co/coredns/package.nix
@@ -135,6 +135,7 @@ buildGoModule (finalAttrs: {
     maintainers = with lib.maintainers; [
       deltaevo
       djds
+      johanot
       rtreffer
       rushmorem
     ];
